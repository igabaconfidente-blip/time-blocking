<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Add Time Block - Time Block System</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>
        <div class="auth-container" style="max-width: 500px;">
            <h2>${empty block ? 'Schedule Task' : 'Edit Task'}</h2>

            <% if(request.getAttribute("error") !=null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
                <% } %>

                    <form action="task" method="post">
                        <input type="hidden" name="id" value="${block.id}">
                        <div class="form-group">
                            <label for="taskName">Task Name</label>
                            <input type="text" id="taskName" name="taskName" placeholder="e.g. Deep Work, Workout"
                                value="${block.taskName}" required>
                        </div>
                        <div class="form-group">
                            <label for="date">Date</label>
                            <input type="date" id="date" name="date" required
                                value="${empty block ? defaultDate : block.date}">
                        </div>
                        <div class="form-group">
                            <label for="priority">Priority</label>
                            <select id="priority" name="priority">
                                <option value="NON_URGENT" ${block.priority == 'NON_URGENT' ? 'selected' : ''}>Non-Urgent</option>
                                <option value="URGENT" ${block.priority == 'URGENT' ? 'selected' : ''}>Urgent</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="location">Location (Optional)</label>
                            <input type="text" id="location" name="location" placeholder="e.g. Office, Zoom, Library"
                                value="${block.location}">
                        </div>
                        <div style="display: flex; gap: 1rem;">
                            <div class="form-group" style="flex: 1;">
                                <label for="startTime">Start Time</label>
                                <input type="time" id="startTime" name="startTime" value="${block.startTime}" required>
                            </div>
                            <div class="form-group" style="flex: 1;">
                                <label for="endTime">End Time</label>
                                <input type="time" id="endTime" name="endTime" value="${block.endTime}" required>
                            </div>
                        </div>
                        <button type="submit">${empty block ? 'Add to Schedule' : 'Update Block'}</button>
                        <div class="auth-footer">
                            <a href="dashboard">Cancel and return to Dashboard</a>
                        </div>
                    </form>
        </div>
    </body>

    </html>