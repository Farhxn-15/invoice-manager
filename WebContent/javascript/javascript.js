// Show/hide Add Invoice popup and toggle button styles
function addmyFunction() {
    const addPopup = document.getElementById("add_popup");
    const isHidden = addPopup.style.display === "none" || addPopup.style.display === "";
    if (isHidden) {
        addPopup.style.display = "block";
        // Highlight Add button, reset others
        document.getElementById("add_btn").style.borderColor = "#14AFF1";
        document.getElementById("edit_btn").style.borderColor = "#97A9";
        document.getElementById("delete_btn").style.borderColor = "#9797A9";


        document.getElementById("addtext").style.color = "#FFFFFF";
        document.getElementById("edittext").style.color = "#9797A9";
        document.getElementById("deletetext").style.color = "#9797A9";


        // Reset search box styling
        document.getElementById("inputtext").style.borderColor = "#356680";
        document.getElementById("search_btn").style.borderColor = "#356680";
    } else {
        addPopup.style.display = "none";
    }
}


// Global variable to hold selected record id for editing
let checkedValue = null;


// Show/hide Edit Invoice popup without auto-submitting form
function editmyFunction() {
    const editPopup = document.getElementById("edit_popup");
    const isHidden = editPopup.style.display === "none" || editPopup.style.display === "";

    const selectedCheckbox = document.querySelector('.messageCheckbox:checked');
    if (!selectedCheckbox) {
        alert("Please select a record to edit!");
        return;
    }
    checkedValue = selectedCheckbox.value;

    if (isHidden) {
        editPopup.style.display = "block";
        // Highlight Edit button, reset others
        document.getElementById("edit_btn").style.borderColor = "#14AFF1";
        document.getElementById("add_btn").style.borderColor = "#9797A9";
        document.getElementById("delete_btn").style.borderColor = "#9797A9";

        document.getElementById("edittext").style.color = "#FFFFFF";
        document.getElementById("addtext").style.color = "#9797A9";
        document.getElementById("deletetext").style.color = "#9797A9";

        document.getElementById("inputtext").style.borderColor = "#356680";
        document.getElementById("search_btn").style.borderColor = "#356680";
    } else {
        editPopup.style.display = "none";
        // Reset Edit button styling
        document.getElementById("edit_btn").style.borderColor = "#9797A9";
        document.getElementById("edittext").style.color = "#9797A9";
    }

    // Removed form submission here to prevent immediate navigation
}


// Returns the currently selected invoice id for editing
function id() {
    return checkedValue;
}


// Show/hide Delete Invoice popup after checking selection
function deletemyFunction() {
    const deletePopup = document.getElementById("delete_popup");
    const isHidden = deletePopup.style.display === "none" || deletePopup.style.display === "";


    const checkedBoxes = document.querySelectorAll('.messageCheckbox:checked');
    if (checkedBoxes.length === 0) {
        alert("Please select at least one record to delete!");
        return;
    }


    if (isHidden) {
        deletePopup.style.display = "block";
        // Highlight Delete button, reset others
        document.getElementById("delete_btn").style.borderColor = "#14AFF1";
        document.getElementById("add_btn").style.borderColor = "#9797A9";
        document.getElementById("edit_btn").style.borderColor = "#9797A9";


        document.getElementById("deletetext").style.color = "#FFFFFF";
        document.getElementById("addtext").style.color = "#9797A9";
        document.getElementById("edittext").style.color = "#9797A9";


        document.getElementById("inputtext").style.borderColor = "#356680";
        document.getElementById("search_btn").style.borderColor = "#356680";
    } else {
        deletePopup.style.display = "none";
        // Reset Delete button styling
        document.getElementById("delete_btn").style.borderColor = "#9797A9";
        document.getElementById("deletetext").style.color = "#9797A9";
    }
}


// Validate search input before submitting
function searchmyFunction(event) {
    const input = document.getElementById("inputtext");
    if (input.value.trim().length === 0) {
        alert("Please enter an invoice number to search.");
        event.preventDefault();
        return false;
    }


    // Reset buttons styling on search focus
    document.getElementById("edit_btn").style.borderColor = "#9797A9";
    document.getElementById("add_btn").style.borderColor = "#9797A9";
    document.getElementById("delete_btn").style.borderColor = "#9797A9";


    document.getElementById("search_btn").style.borderColor = "#14AFF1";
    input.style.borderColor = "#14AFF1";
    return true;
}


// Style search box on focus
function searchboxcolormyFunction() {
    document.getElementById("edit_btn").style.borderColor = "#9797A9";
    document.getElementById("add_btn").style.borderColor = "#9797A9";
    document.getElementById("delete_btn").style.borderColor = "#9797A9";


    document.getElementById("search_btn").style.borderColor = "#14AFF1";
    document.getElementById("inputtext").style.borderColor = "#14AFF1";
}


// Hide specified popup and reset button styles
function closePopup(id) {
    const popup = document.getElementById(id);
    if (popup) {
        popup.style.display = "none";
    }
    document.getElementById("edit_btn").style.borderColor = "#9797A9";
    document.getElementById("add_btn").style.borderColor = "#9797A9";
    document.getElementById("delete_btn").style.borderColor = "#9797A9";


    document.getElementById("edittext").style.color = "#9797A9";
    document.getElementById("addtext").style.color = "#9797A9";
    document.getElementById("deletetext").style.color = "#9797A9";


    document.getElementById("inputtext").style.borderColor = "#356680";
    document.getElementById("search_btn").style.borderColor = "#356680";
}


// Shortcut to close specific popups
function closebox() {
    closePopup("edit_popup");
}
function closedelete() {
    closePopup("delete_popup");
}
function closeadd() {
    closePopup("add_popup");
}


// Row highlighting on checkbox change
function myFunction(rowElement, checkbox) {
    if (checkbox.checked) {
        rowElement.style.backgroundColor = '#2A5368';
    } else {
        rowElement.style.backgroundColor = 'transparent';
    }
}


// Enable "Add" button only if all required fields have values
function success() {
    const requiredFields = ["customer_name", "duedate", "customer_no", "invoice_no", "invoice_amount", "notes"];
    const allFilled = requiredFields.every(id => {
        const el = document.getElementById(id);
        return el && el.value.trim() !== "";
    });


    const addButton = document.getElementById('addbtn');
    if (allFilled) {
        addButton.disabled = false;
        addButton.style.backgroundColor = "#14AFF1";
        addButton.style.cursor = "pointer";
    } else {
        addButton.disabled = true;
        addButton.style.backgroundColor = "#9797A9";
        addButton.style.cursor = "default";
    }
}


// Submit form for edit action (if required in flow)
function editform() {
    document.getElementById("formvalidation").submit();
}


// Submit form for add action and notify user
function addform() {
    document.getElementById("formvalidation").action = 'add';
    document.getElementById("formvalidation").submit();
    alert("Added invoice successfully.");
}


// Submit form for delete action after confirmation
function deleteform() {
    const selected = document.querySelectorAll('.messageCheckbox:checked');
    if (selected.length === 0) {
        alert("Please select at least one record to delete.");
        return;
    }
    if (confirm("Are you sure you want to delete selected records?")) {
        document.getElementById("formvalidation").action = 'delete';
        document.getElementById("formvalidation").submit();
        alert("Deleted successfully.");
    }
}


// Clear Add Invoice form inputs and disable add button
function clearform() {
    const inputs = ["customer_name", "duedate", "customer_no", "invoice_no", "invoice_amount", "notes"];
    inputs.forEach(id => {
        const el = document.getElementById(id);
        if (el) el.value = "";
    });
    success(); // Disable add button
}


// Navigate to home page correctly
function home() {
    window.location.href = CONTEXT_PATH + "/";
}


// Submit edited invoice details
function savechanges() {
    const form = document.getElementById("editedinvoicedetail");
    form.action = 'update';
    form.submit();
    alert("Invoice updated successfully.");
}
