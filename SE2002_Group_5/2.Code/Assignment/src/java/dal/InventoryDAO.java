package dal;

import model.InventorySummary;
import model.VariantStockView;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class InventoryDAO extends DBContext {
public List<InventorySummary> getInventorySummary() throws Exception {
    List<InventorySummary> list = new ArrayList<>();

    String sql = """
        SELECT 
            p.productID,
            p.productName,
            p.image,
            ISNULL(v.totalStock, 0) AS totalStock,
            ISNULL(i.warehouseLocation, N'Kho TP.HCM') AS warehouseLocation,
            ISNULL(CONVERT(VARCHAR(19), i.updatedTime, 120), 'Chưa cập nhật') AS updatedTime
        FROM Products p
        LEFT JOIN (
            SELECT productID, SUM(ISNULL(stock, 0)) AS totalStock
            FROM ProductVariants
            GROUP BY productID
        ) v ON p.productID = v.productID
        LEFT JOIN Inventory i ON p.productID = i.productID
        WHERE (p.isDeleted = 0 OR p.isDeleted IS NULL)
        ORDER BY p.productID DESC
    """;

    try (Connection con = getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            InventorySummary item = new InventorySummary();
            item.setProductID(rs.getInt("productID"));
            item.setProductName(rs.getString("productName"));
            item.setImage(rs.getString("image"));
            item.setTotalStock(rs.getInt("totalStock"));
            item.setWarehouseLocation(rs.getString("warehouseLocation"));
            item.setUpdatedTime(rs.getString("updatedTime"));
            list.add(item);
        }
    }

    return list;
}
    

    public List<VariantStockView> getVariantStockByProduct(int productID) throws Exception {
        List<VariantStockView> list = new ArrayList<>();

        String sql = """
            SELECT 
                variantID,
                productID,
                flavor,
                price,
                stock,
                status
            FROM ProductVariants
            WHERE productID = ?
            ORDER BY variantID ASC
        """;

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, productID);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    VariantStockView v = new VariantStockView();
                    v.setVariantID(rs.getInt("variantID"));
                    v.setProductID(rs.getInt("productID"));
                    v.setFlavor(rs.getString("flavor"));
                    v.setPrice(rs.getDouble("price"));
                    v.setStock(rs.getInt("stock"));
                    v.setStatus(rs.getInt("status"));
                    list.add(v);
                }
            }
        }

        return list;
    }

    public String getProductNameById(int productID) throws Exception {
        String sql = "SELECT productName FROM Products WHERE productID = ?";
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, productID);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getString("productName");
                }
            }
        }
        return "";
    }

    public void syncInventoryFromVariants() throws Exception {
    String insertMissingSql = """
        INSERT INTO Inventory(productID, stockQty, warehouseLocation, updatedBy, updatedTime)
        SELECT 
            p.productID,
            ISNULL(v.totalStock, 0),
            N'Kho TP.HCM',
            2,
            GETDATE()
        FROM Products p
        LEFT JOIN (
            SELECT productID, SUM(ISNULL(stock, 0)) AS totalStock
            FROM ProductVariants
            GROUP BY productID
        ) v ON p.productID = v.productID
        LEFT JOIN Inventory i ON p.productID = i.productID
        WHERE (p.isDeleted = 0 OR p.isDeleted IS NULL)
          AND i.productID IS NULL
    """;

    String updateSql = """
        UPDATE i
        SET 
            i.stockQty = ISNULL(v.totalStock, 0),
            i.updatedTime = GETDATE()
        FROM Inventory i
        JOIN Products p ON i.productID = p.productID
        LEFT JOIN (
            SELECT productID, SUM(ISNULL(stock, 0)) AS totalStock
            FROM ProductVariants
            GROUP BY productID
        ) v ON i.productID = v.productID
        WHERE (p.isDeleted = 0 OR p.isDeleted IS NULL)
    """;

    try (Connection con = getConnection()) {
        con.setAutoCommit(false);
        try (
            PreparedStatement psInsert = con.prepareStatement(insertMissingSql);
            PreparedStatement psUpdate = con.prepareStatement(updateSql)
        ) {
            psInsert.executeUpdate();
            psUpdate.executeUpdate();
            con.commit();
        } catch (Exception e) {
            con.rollback();
            throw e;
        } finally {
            con.setAutoCommit(true);
        }
    }
}

    public boolean updateVariantStock(int variantID, int newStock) throws Exception {
        String getProductSql = "SELECT productID FROM ProductVariants WHERE variantID = ?";
        String updateVariantSql = "UPDATE ProductVariants SET stock = ? WHERE variantID = ?";

        String insertInventoryIfMissingSql = """
            INSERT INTO Inventory(productID, stockQty, warehouseLocation, updatedBy, updatedTime)
            SELECT ?, 0, N'Kho TP.HCM', 2, GETDATE()
            WHERE NOT EXISTS (
                SELECT 1 FROM Inventory WHERE productID = ?
            )
        """;

        String updateInventorySql = """
            UPDATE i
            SET 
                i.stockQty = x.totalStock,
                i.updatedTime = GETDATE()
            FROM Inventory i
            JOIN (
                SELECT productID, SUM(ISNULL(stock, 0)) AS totalStock
                FROM ProductVariants
                WHERE productID = ?
                GROUP BY productID
            ) x ON i.productID = x.productID
            WHERE i.productID = ?
        """;

        Connection con = null;
        PreparedStatement psGet = null;
        PreparedStatement psUpdateVariant = null;
        PreparedStatement psInsertInventory = null;
        PreparedStatement psUpdateInventory = null;
        ResultSet rs = null;

        try {
            con = getConnection();
            con.setAutoCommit(false);

            int productID = 0;

            psGet = con.prepareStatement(getProductSql);
            psGet.setInt(1, variantID);
            rs = psGet.executeQuery();

            if (rs.next()) {
                productID = rs.getInt("productID");
            } else {
                con.rollback();
                return false;
            }

            psUpdateVariant = con.prepareStatement(updateVariantSql);
            psUpdateVariant.setInt(1, newStock);
            psUpdateVariant.setInt(2, variantID);

            int updated = psUpdateVariant.executeUpdate();
            if (updated <= 0) {
                con.rollback();
                return false;
            }

            psInsertInventory = con.prepareStatement(insertInventoryIfMissingSql);
            psInsertInventory.setInt(1, productID);
            psInsertInventory.setInt(2, productID);
            psInsertInventory.executeUpdate();

            psUpdateInventory = con.prepareStatement(updateInventorySql);
            psUpdateInventory.setInt(1, productID);
            psUpdateInventory.setInt(2, productID);
            psUpdateInventory.executeUpdate();

            con.commit();
            return true;

        } catch (Exception e) {
            if (con != null) {
                con.rollback();
            }
            throw e;
        } finally {
            if (rs != null) rs.close();
            if (psGet != null) psGet.close();
            if (psUpdateVariant != null) psUpdateVariant.close();
            if (psInsertInventory != null) psInsertInventory.close();
            if (psUpdateInventory != null) psUpdateInventory.close();
            if (con != null) {
                con.setAutoCommit(true);
                con.close();
            }
        }
    }
}