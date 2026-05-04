<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Dashboard - Time Block System</title>
            <link rel="stylesheet" href="css/style.css">
            <style>
                .dashboard-container {
                    width: 100%;
                    max-width: 900px;
                    margin: 2rem auto;
                    padding: 0 1rem;
                }

                .header-nav {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 2rem;
                    background: white;
                    padding: 1rem 2rem;
                    border-radius: 1rem;
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
                }

                .productivity-badge {
                    background: var(--primary-color);
                    color: white;
                    padding: 1.5rem;
                    border-radius: 1rem;
                    text-align: center;
                    margin-bottom: 2rem;
                }

                .productivity-badge h3 {
                    margin: 0;
                    font-size: 1rem;
                    opacity: 0.9;
                }

                .productivity-badge .score {
                    font-size: 3rem;
                    font-weight: 800;
                }

                .task-card {
                    background: white;
                    margin-bottom: 1rem;
                    padding: 1rem 1.5rem;
                    border-radius: 0.75rem;
                    display: flex;
                    align-items: center;
                    box-shadow: 0 1px 2px rgba(0, 0, 0, 0.05);
                    transition: transform 0.2s;
                }

                .task-card:hover {
                    transform: translateY(-2px);
                }

                .task-info {
                    flex-grow: 1;
                }

                .task-name {
                    font-weight: 600;
                    font-size: 1.125rem;
                }

                .task-time {
                    font-size: 0.875rem;
                    color: #6b7280;
                }

                .completed {
                    text-decoration: line-through;
                    opacity: 0.6;
                }

                .actions {
                    display: flex;
                    gap: 0.75rem;
                }

                .btn-sm {
                    padding: 0.4rem 0.8rem;
                    font-size: 0.875rem;
                    width: auto;
                }

                .btn-danger {
                    background-color: var(--error-color);
                }

                .btn-success {
                    background-color: var(--success-color);
                }
                
                /* Modal Styles */
                .modal-overlay {
                    display: none;
                    position: fixed;
                    top: 0; left: 0; right: 0; bottom: 0;
                    background: rgba(0,0,0,0.5);
                    z-index: 1000;
                    align-items: center; justify-content: center;
                }
                .modal-content {
                    background: white;
                    padding: 2rem;
                    border-radius: 1rem;
                    width: 90%;
                    max-width: 600px;
                    max-height: 80vh;
                    overflow-y: auto;
                    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
                }
                .modal-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 1.5rem;
                }
                .modal-close {
                    background: none; border: none; font-size: 1.5rem; cursor: pointer; color: #6b7280;
                }
                .notification-table {
                    width: 100%; border-collapse: collapse;
                }
                .notification-table th, .notification-table td {
                    text-align: left; padding: 0.75rem; border-bottom: 1px solid #e5e7eb;
                }
                .notification-table th {
                    background: #f9fafb; font-weight: 600; color: #374151;
                }
            </style>
        </head>

        <body class="dashboard-body">
            <div class="dashboard-container">
                <div class="header-nav">
                    <div>
                        <span style="font-weight: 700; font-size: 1.25rem;">Welcome, ${user.username}</span>
                        <span class="badge"
                            style="margin-left: 0.5rem; background: #eef2ff; color: var(--primary-color); padding: 0.25rem 0.5rem; border-radius: 0.25rem; font-size: 0.75rem;">${user.role}</span>
                    </div>
                    <div style="display: flex; gap: 1rem; align-items: center;">
                        <div style="position: relative; cursor: pointer; padding-top: 5px;" title="Notifications" onclick="openNotifications()">
                            <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#6b7280" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path>
                                <path d="M13.73 21a2 2 0 0 1-3.46 0"></path>
                            </svg>
                            <span style="position: absolute; top: 3px; right: 2px; width: 8px; height: 8px; background: var(--error-color); border-radius: 50%; border: 2px solid white;"></span>
                        </div>
                        <form action="dashboard" method="get" style="margin: 0;">
                            <input type="date" name="date" value="${selectedDate}" onchange="this.form.submit()"
                                style="padding: 0.5rem; border-radius: 0.5rem; border: 1px solid var(--border-color);">
                        </form>
                        <a href="logout"
                            style="color: var(--error-color); text-decoration: none; font-weight: 500;">Logout</a>
                    </div>
                </div>

                <div style="display: flex; gap: 1rem; margin-bottom: 2rem;">
                    <div class="productivity-badge" style="flex: 1; margin-bottom: 0;">
                        <h3>Productivity Score</h3>
                        <div class="score">${score}%</div>
                        <p style="margin: 0.5rem 0 0;">Focus on your goals for ${selectedDate}</p>
                    </div>
                    <div class="productivity-badge" style="flex: 1; margin-bottom: 0; background: var(--success-color);">
                        <h3>Tasks Completed</h3>
                        <div class="score">${completedTasks} / ${totalTasks}</div>
                        <p style="margin: 0.5rem 0 0;">Great job keeping up!</p>
                    </div>
                </div>

                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                    <h2 style="margin: 0;">
                        <c:choose>
                            <c:when test="${viewType == 'all'}">All Tasks</c:when>
                            <c:when test="${viewType == 'urgent'}">Urgent Tasks</c:when>
                            <c:when test="${viewType == 'nonurgent'}">Normal Tasks</c:when>
                            <c:otherwise>Daily Schedule</c:otherwise>
                        </c:choose>
                    </h2>
                    <div style="display: flex; gap: 0.5rem;">
                        <a href="dashboard" class="btn-sm"
                            style="background: ${viewType == 'daily' ? 'var(--primary-color)' : '#9ca3af'}; text-decoration: none; color: white; border-radius: 0.5rem;">Day</a>
                        <a href="dashboard?view=all" class="btn-sm"
                            style="background: ${viewType == 'all' ? 'var(--primary-color)' : '#9ca3af'}; text-decoration: none; color: white; border-radius: 0.5rem;">All</a>
                        <a href="dashboard?view=urgent" class="btn-sm"
                            style="background: ${viewType == 'urgent' ? 'var(--error-color)' : '#9ca3af'}; text-decoration: none; color: white; border-radius: 0.5rem;">Urgent</a>
                        <a href="dashboard?view=nonurgent" class="btn-sm"
                            style="background: ${viewType == 'nonurgent' ? '#10b981' : '#9ca3af'}; text-decoration: none; color: white; border-radius: 0.5rem;">Normal</a>
                        <a href="task" class="btn"
                            style="background: var(--success-color); color: white; padding: 0.4rem 1rem; border-radius: 0.5rem; text-decoration: none; font-weight: 600; font-size: 0.875rem;">+
                            Add</a>
                    </div>
                </div>

                <c:forEach var="block" items="${blocks}">
                    <div class="task-card" data-date="${block.date != null ? block.date : selectedDate}" data-start="${block.startTime}" data-end="${block.endTime}" data-name="${block.taskName}" data-completed="${block.completed}">
                        <div class="task-info">
                            <div class="task-name ${block.completed ? 'completed' : ''}">
                                ${block.taskName}
                                <c:choose>
                                    <c:when test="${block.priority == 'URGENT'}">
                                        <span style="font-size: 0.75rem; background: var(--error-color); color: white; padding: 0.15rem 0.4rem; border-radius: 4px; margin-left: 0.5rem; vertical-align: middle;">Urgent 🔥</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span style="font-size: 0.75rem; background: #10b981; color: white; padding: 0.15rem 0.4rem; border-radius: 4px; margin-left: 0.5rem; vertical-align: middle;">Normal ✅</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <c:if test="${not empty block.location}">
                                <div style="font-size: 0.85rem; color: #6b7280; margin-top: 0.25rem;">
                                    📍 ${block.location}
                                </div>
                            </c:if>
                            <div class="task-time">
                                <c:if test="${viewType == 'all'}">
                                    <span style="font-weight: 600; color: var(--primary-color);">${block.date}</span> |
                                </c:if>
                                ${block.startTime} - ${block.endTime}
                                <span class="countdown-badge" style="margin-left: 0.5rem; font-weight: 600; font-size: 0.8rem;"></span>
                            </div>
                        </div>
                        <div class="actions">
                            <c:choose>
                                <c:when test="${not block.completed}">
                                    <a href="task?action=toggle&id=${block.id}&status=true" class="btn-sm btn-success"
                                        style="text-decoration: none; color: white; border-radius: 0.4rem;">Complete</a>
                                </c:when>
                                <c:otherwise>
                                    <a href="task?action=toggle&id=${block.id}&status=false" class="btn-sm"
                                        style="background: #9ca3af; text-decoration: none; color: white; border-radius: 0.4rem;">Undo</a>
                                </c:otherwise>
                            </c:choose>
                            <a href="task?action=edit&id=${block.id}" class="btn-sm"
                                style="background: var(--primary-color); text-decoration: none; color: white; border-radius: 0.4rem;">Edit</a>
                            <a href="task?action=delete&id=${block.id}" class="btn-sm btn-danger"
                                style="text-decoration: none; color: white; border-radius: 0.4rem;"
                                onclick="return confirm('Delete this block?')">Delete</a>
                        </div>
                    </div>
                </c:forEach>

                <c:if test="${empty blocks}">
                    <div
                        style="text-align: center; padding: 3rem; background: white; border-radius: 1rem; color: #6b7280;">
                        No time blocks scheduled for this day yet.
                    </div>
                </c:if>
            </div>

            <!-- Notifications Modal -->
            <div id="notificationModal" class="modal-overlay">
                <div class="modal-content">
                    <div class="modal-header">
                        <h2 style="margin: 0; font-size: 1.25rem;">Upcoming Deadlines</h2>
                        <button class="modal-close" onclick="closeNotifications()">&times;</button>
                    </div>
                    <table class="notification-table">
                        <thead>
                            <tr>
                                <th>Task Name</th>
                                <th>Ends At</th>
                                <th>Time Left</th>
                            </tr>
                        </thead>
                        <tbody id="notificationTableBody">
                            <!-- Populated by JS -->
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Toast Notification Container -->
            <div id="toastContainer" class="toast-container"></div>
            
            <script>
                document.addEventListener('DOMContentLoaded', () => {
                    // Request notification permission
                    if ("Notification" in window && Notification.permission !== "granted" && Notification.permission !== "denied") {
                        Notification.requestPermission();
                    }

                    window.openNotifications = function() {
                        const modal = document.getElementById('notificationModal');
                        const tbody = document.getElementById('notificationTableBody');
                        tbody.innerHTML = '';

                        const now = new Date();
                        const todayStr = new Date(now.getTime() - (now.getTimezoneOffset() * 60000)).toISOString().split('T')[0];
                        const nowTotal = now.getHours() * 60 + now.getMinutes();
                        let found = false;

                        document.querySelectorAll('.task-card').forEach(card => {
                            const isCompleted = card.getAttribute('data-completed') === 'true';
                            if (isCompleted) return;
                            const taskDateStr = card.getAttribute('data-date');
                            if (taskDateStr !== todayStr) return;

                            const endTimeStr = card.getAttribute('data-end');
                            const taskName = card.getAttribute('data-name');
                            
                            if (endTimeStr) {
                                const parts = endTimeStr.split(':');
                                if (parts.length >= 2) {
                                    const endTotal = parseInt(parts[0], 10) * 60 + parseInt(parts[1], 10);
                                    const diff = endTotal - nowTotal;

                                    // Tasks ending within 60 minutes
                                    if (diff >= 0 && diff <= 60) {
                                        found = true;
                                        const tr = document.createElement('tr');
                                        tr.innerHTML = 
                                            '<td style="font-weight: 500;">' + taskName + '</td>' + 
                                            '<td>' + endTimeStr + '</td>' + 
                                            '<td style="color: var(--error-color); font-weight: bold;">' + diff + ' min</td>';
                                        tbody.appendChild(tr);
                                    }
                                }
                            }
                        });

                        if (!found) {
                            tbody.innerHTML = '<tr><td colspan="3" style="text-align: center; padding: 2rem; color: #6b7280;">No tasks ending within 1 hour.</td></tr>';
                        }
                        
                        modal.style.display = 'flex';
                    };

                    window.closeNotifications = function() {
                        document.getElementById('notificationModal').style.display = 'none';
                    };

                    function updateDashboardCountdowns() {
                        const now = new Date();
                        const todayStr = new Date(now.getTime() - (now.getTimezoneOffset() * 60000)).toISOString().split('T')[0];
                        const nowTotal = now.getHours() * 60 + now.getMinutes();

                        document.querySelectorAll('.task-card').forEach(card => {
                            const isCompleted = card.getAttribute('data-completed') === 'true';
                            const badge = card.querySelector('.countdown-badge');
                            if (!badge) return;
                            
                            if (isCompleted) {
                                badge.textContent = '';
                                return;
                            }
                            
                            const taskDateStr = card.getAttribute('data-date');
                            const startTimeStr = card.getAttribute('data-start');
                            const endTimeStr = card.getAttribute('data-end');

                            let isOverdue = false;
                            
                            if (taskDateStr && taskDateStr < todayStr) {
                                isOverdue = true;
                            } else if (taskDateStr === todayStr && endTimeStr) {
                                const endParts = endTimeStr.split(':');
                                if (endParts.length >= 2) {
                                    const endTotal = parseInt(endParts[0], 10) * 60 + parseInt(endParts[1], 10);
                                    if (nowTotal > endTotal) {
                                        isOverdue = true;
                                    }
                                }
                            }

                            if (isOverdue) {
                                badge.innerHTML = '<span style="background: var(--error-color); color: white; padding: 0.15rem 0.4rem; border-radius: 4px; font-size: 0.75rem;">Overdue ⚠️</span>';
                                return;
                            }

                            if (taskDateStr !== todayStr) {
                                badge.textContent = '';
                                return;
                            }
                            
                            if (startTimeStr && endTimeStr) {
                                const startParts = startTimeStr.split(':');
                                const endParts = endTimeStr.split(':');
                                
                                const startTotal = parseInt(startParts[0], 10) * 60 + parseInt(startParts[1], 10);
                                const endTotal = parseInt(endParts[0], 10) * 60 + parseInt(endParts[1], 10);
                                
                                if (nowTotal >= startTotal && nowTotal <= endTotal) {
                                    const diff = endTotal - nowTotal;
                                    badge.textContent = "(In progress: " + diff + "m left)";
                                    badge.style.color = diff <= 20 ? 'var(--error-color)' : '#eab308'; // Red if <=20, else golden
                                } else if (nowTotal < startTotal) {
                                    const diff = startTotal - nowTotal;
                                    if (diff <= 60) {
                                        badge.textContent = "(Starts in " + diff + "m)";
                                        badge.style.color = 'var(--primary-color)';
                                    } else {
                                        badge.textContent = '';
                                    }
                                } else {
                                    badge.textContent = ''; // Removed text, handled by overdue check
                                }
                            }
                        });
                    }

                    const shownNotifications = new Set();

                    function showToast(taskName, timeText, isEnding = false) {
                        const container = document.getElementById('toastContainer');
                        const toast = document.createElement('div');
                        toast.className = 'toast';
                        
                        const bellIcon = 
                            '<div class="toast-icon">' +
                                '<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">' +
                                    '<path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path>' +
                                    '<path d="M13.73 21a2 2 0 0 1-3.46 0"></path>' +
                                '</svg>' +
                            '</div>';

                        toast.innerHTML = 
                            bellIcon +
                            '<div class="toast-content">' +
                                '<span class="toast-time">' + timeText + '</span>' +
                                '<span class="toast-title">' + taskName + '</span>' +
                            '</div>' +
                            '<button class="toast-close">&times;</button>';

                        container.appendChild(toast);

                        // Trigger animation
                        setTimeout(() => toast.classList.add('toast-show'), 100);

                        // Native notification
                        if ("Notification" in window && Notification.permission === "granted") {
                            new Notification(isEnding ? "Task Ending Soon" : "Time Block Starting Soon", {
                                body: taskName + " " + (isEnding ? 'ends' : 'starts') + " at " + timeText,
                            });
                        }

                        // Close handlers
                        const closeBtn = toast.querySelector('.toast-close');
                        const removeToast = () => {
                            toast.classList.remove('toast-show');
                            toast.classList.add('toast-hide');
                            setTimeout(() => toast.remove(), 300);
                        };
                        
                        closeBtn.addEventListener('click', removeToast);
                        // Auto-dismiss after 10 seconds
                        setTimeout(removeToast, 10000);
                    }

                    function checkReminders() {
                        const now = new Date();
                        // Get local timezone 'YYYY-MM-DD'
                        const todayStr = new Date(now.getTime() - (now.getTimezoneOffset() * 60000)).toISOString().split('T')[0];
                        const currentHr = now.getHours();
                        const currentMin = now.getMinutes();
                        const nowTotal = currentHr * 60 + currentMin;

                        document.querySelectorAll('.task-card').forEach(card => {
                            const isCompleted = card.getAttribute('data-completed') === 'true';
                            if (isCompleted) return;

                            const taskDateStr = card.getAttribute('data-date');
                            if (taskDateStr !== todayStr) return;

                            const startTimeStr = card.getAttribute('data-start');
                            const endTimeStr = card.getAttribute('data-end');
                            const taskName = card.getAttribute('data-name');
                            
                            if (startTimeStr && !shownNotifications.has('start:' + taskName)) {
                                const parts = startTimeStr.split(':');
                                if (parts.length >= 2) {
                                    const startHr = parseInt(parts[0], 10);
                                    const startMin = parseInt(parts[1], 10);
                                    const startTotal = startHr * 60 + startMin;
                                    const diff = startTotal - nowTotal;

                                    if (diff >= 0 && diff <= 5) {
                                        showToast(taskName, startTimeStr, false);
                                        shownNotifications.add('start:' + taskName);
                                    }
                                }
                            }
                            
                            if (endTimeStr && !shownNotifications.has('end:' + taskName)) {
                                const parts = endTimeStr.split(':');
                                if (parts.length >= 2) {
                                    const endHr = parseInt(parts[0], 10);
                                    const endMin = parseInt(parts[1], 10);
                                    const endTotal = endHr * 60 + endMin;
                                    const diff = endTotal - nowTotal;

                                    // Remind at most 30 minutes left
                                    if (diff >= 0 && diff <= 30) {
                                        showToast(taskName, diff + "m left (ends " + endTimeStr + ")", true);
                                        shownNotifications.add('end:' + taskName);
                                    }
                                }
                            }
                        });
                    }

                    // Check immediately and then every minute
                    checkReminders();
                    updateDashboardCountdowns();
                    setInterval(() => {
                        checkReminders();
                        updateDashboardCountdowns();
                    }, 60000);
                });
            </script>
        </body>

        </html>