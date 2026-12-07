function formatMoney(value) {
    return new Intl.NumberFormat('vi-VN').format(value) + '₫';
}

Chart.defaults.font.family = 'Roboto, Arial, sans-serif';
Chart.defaults.color = '#666';

if (typeof hasLineChart !== 'undefined' && hasLineChart) {
    const lineEl = document.getElementById('lineChart');

    if (lineEl) {
        new Chart(lineEl, {
            type: 'line',
            data: {
                labels: chartLabels,
                datasets: [
                    {
                        label: (typeof TEXT_REVENUE !== 'undefined') ? TEXT_REVENUE : 'Doanh thu',
                        data: chartRevenue,
                        borderColor: '#1565c0',
                        backgroundColor: 'transparent',
                        borderWidth: 3,
                        tension: 0.35,
                        pointRadius: 4,
                        pointHoverRadius: 5
                    },
                    {
                        label: (typeof TEXT_COST !== 'undefined') ? TEXT_COST : 'Ti\u1EC1n v\u1ED1n',
                        data: chartCost,
                        borderColor: '#ef6c00',
                        backgroundColor: 'transparent',
                        borderWidth: 3,
                        tension: 0.35,
                        pointRadius: 4,
                        pointHoverRadius: 5
                    },
                    {
                        label: (typeof TEXT_PROFIT !== 'undefined') ? TEXT_PROFIT : 'L\u1EE3i nhu\u1EADn',
                        data: chartProfit,
                        borderColor: '#2e7d32',
                        backgroundColor: 'transparent',
                        borderWidth: 3,
                        tension: 0.35,
                        pointRadius: 4,
                        pointHoverRadius: 5
                    }
                ]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                interaction: {
                    mode: 'index',
                    intersect: false
                },
                plugins: {
                    legend: {
                        position: 'top',
                        labels: {
                            boxWidth: 44,
                            usePointStyle: false
                        }
                    },
                    tooltip: {
                        callbacks: {
                            label: function (context) {
                                return context.dataset.label + ': ' + formatMoney(context.raw);
                            }
                        }
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            callback: function (value) {
                                return new Intl.NumberFormat('vi-VN').format(value);
                            }
                        }
                    }
                }
            }
        });
    }
}

if (typeof hasBarChart !== 'undefined' && hasBarChart) {
    const barEl = document.getElementById('barChart');

    if (barEl) {
        new Chart(barEl, {
            type: 'bar',
            data: {
                labels: productLabels,
                datasets: [
                    {
                        label: (typeof TEXT_BESTSELLER !== 'undefined')
                            ? TEXT_BESTSELLER
                            : 'Bi\u1EC3u \u0111\u1ED3 s\u1EA3n ph\u1EA9m b\u00E1n ch\u1EA1y',
                        data: productData,
                        backgroundColor: '#5c6bc0',
                        borderRadius: 8,
                        maxBarThickness: 42
                    }
                ]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        display: false
                    },
                    tooltip: {
                        callbacks: {
                            label: function (context) {
                                return 'Đã bán: ' + context.raw;
                            }
                        }
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            precision: 0
                        }
                    }
                }
            }
        });
    }
}