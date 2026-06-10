function validateLoginForm() {
    var email = document.getElementById('email').value;
    var password = document.getElementById('password').value;
    
    if (email.trim() === '') {
        alert('Please enter email');
        return false;
    }
    if (password.trim() === '') {
        alert('Please enter password');
        return false;
    }
    return true;
}

function validateRegisterForm() {
    var fullName = document.getElementById('fullName').value;
    var email = document.getElementById('email').value;
    var password = document.getElementById('password').value;
    var confirmPassword = document.getElementById('confirmPassword').value;
    
    if (fullName.trim() === '') {
        alert('Please enter full name');
        return false;
    }
    
    var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailPattern.test(email)) {
        alert('Please enter a valid email address');
        return false;
    }
    
    if (password.length < 4) {
        alert('Password must be at least 4 characters');
        return false;
    }
    
    if (password !== confirmPassword) {
        alert('Passwords do not match');
        return false;
    }
    
    return true;
}

function validateTaskForm() {
    var title = document.getElementById('title').value;
    var dueDate = document.getElementById('dueDate').value;
    
    if (title.trim() === '') {
        alert('Please enter task title');
        return false;
    }
    
    if (dueDate === '') {
        alert('Please select due date');
        return false;
    }
    
    var selectedDate = new Date(dueDate);
    var today = new Date();
    today.setHours(0, 0, 0, 0);
    
    if (selectedDate < today) {
        alert('Due date cannot be in the past');
        return false;
    }
    
    return true;
}

function validateProfileForm() {
    var fullName = document.getElementById('fullName').value;
    
    if (fullName.trim() === '') {
        alert('Please enter full name');
        return false;
    }
    
    return true;
}

function validateAdminForm() {
    var fullName = document.querySelector('input[name="fullName"]').value;
    var email = document.querySelector('input[name="email"]').value;
    var password = document.querySelector('input[name="password"]').value;
    
    if (fullName.trim() === '') {
        alert('Please enter full name');
        return false;
    }
    
    var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailPattern.test(email)) {
        alert('Please enter a valid email address');
        return false;
    }
    
    if (password.length < 4) {
        alert('Password must be at least 4 characters');
        return false;
    }
    
    return true;
}