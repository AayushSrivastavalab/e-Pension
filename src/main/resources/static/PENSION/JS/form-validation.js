

function validateTab1() {
    let ret = true;

    // Clear all previous error messages
    $('.error').text('');

    // Get trimmed field values
    let penType = $('#PEN_TYPE').val()?.trim();
    let employeeId = $('#EMPLOYEE_ID').val()?.trim();
    let empName = $('#EMP_NAME').val()?.trim();
    let maritalStatus = $('#MARITAL_STATUS').val()?.trim();
    let gender = $('#GENDER').val()?.trim();
    let dob = $('#dob').val();
    let doj = $('#doj').val();
    let dor = $('#dor').val();
    let fatherName = $('#FATHER_NAME').val()?.trim();
    let spouseName = $('#SPOUSE_NAME').val()?.trim();
    let pensionerName = $('#PensionerName').val()?.trim();
    let dobP = $('#Dob_P').val();
    let genderP = $('#Gender_P').val()?.trim();
    let idMark = $('#Id_Mark').val()?.trim();
    let height = $('#Height').val()?.trim();
    let locality = $('#Locality').val()?.trim();
    let pin = $('#PIN').val()?.trim();
    let province = $('#Province').val()?.trim();
    let psd = $('#PSD').val();
    let pcd = $('#PCD').val();
    let gratuity = $('#Gratuity').val()?.trim();
    let officeDetails = $('#Office_DETAILS').val()?.trim();
    let lastDesignation = $('#Last_Designation').val()?.trim();
    let departmentName = $('#Department_name').val()?.trim();
    let lastofficeaddress = $('#Last_Office_Address').val()?.trim();
    let category = $('#basic_salary_category').val()?.trim();
    let payMatrix = $('#Pay_Matrix').val()?.trim();
    let payMatrixLevel = $('#Pay_Matrix_Level').val()?.trim();
    let da = $('#DA').val()?.trim();
    // let houseNo = $('#OfficeLocality').val()?.trim();
    let commutation = $('#Commutation').val()?.trim();
    let commission = $('#Pay_Commission').val()?.trim();
    let npaOffice = $('#NPA').val()?.trim();
    let basicPay = $('#Basic_Pay').val()?.trim();
    let treasuryName = $('#Treasury_Name').val()?.trim();
    let bankName = $('#Bank_Name').val()?.trim();
    let bankCode = $('#Bank_Code').val()?.trim();
    let ifsc = $('#Bank_IFSC_Code').val()?.trim();
    let treasuryCode = $('#Treasury_Code').val()?.trim();
    let account = $('#Bank_Account_No').val()?.trim();
    let panNo = $('#PAN_No').val()?.trim();

    if ($('#PEN_TYPE').val() === '') {
        $('#PEN_TYPE_ERROR').text('Please select a retirement type');
        console.log("Validation Failed: PEN_TYPE");
        ret = false;
    }
    console.log("PEN_TYPE valid status: " + ret);

    if ($('#EMPLOYEE_ID').val().trim() === '') {
        $('#EMPLOYEE_ID_ERROR').text('Employee ID is required');
        console.log("Validation Failed: EMPLOYEE_ID");
        ret = false;
    }
    console.log("EMPLOYEE_ID valid status: " + ret);

    if ($('#EMP_NAME').val().trim() === '') {
        $('#EMP_NAME_ERROR').text('Employee Name is required');
        console.log("Validation Failed: EMP_NAME");
        ret = false;
    }
    console.log("EMP_NAME valid status: " + ret);

    if ($('#MARITAL_STATUS').val() === '') {
        $('#MARITAL_STATUS_ERROR').text('Marital status is required');
        console.log("Validation Failed: MARITAL_STATUS");
        ret = false;
    }
    console.log("MARITAL_STATUS valid status: " + ret);

    if ($('#GENDER').val() === '') {
        $('#GENDER_ERROR').text('Gender is required');
        console.log("Validation Failed: GENDER");
        ret = false;
    }
    console.log("GENDER valid status: " + ret);

    if ($('#dob').val().trim() === '') {
        $('#DOB_ERROR').text('Date of birth is required');
        console.log("Validation Failed: DOB");
        ret = false;
    }
    console.log("DOB valid status: " + ret);

    if ($('#doj').val().trim() === '') {
        $('#DOJ_ERROR').text('Date of joining is required');
        console.log("Validation Failed: DOJ");
        ret = false;
    }
    console.log("DOJ valid status: " + ret);

    if ($('#dor').val().trim() === '') {
        $('#DOR_ERROR').text('Date of retirement is required');
        console.log("Validation Failed: DOR");
        ret = false;
    }
    console.log("DOR valid status: " + ret);

// Father's Name
    if (!fatherName) {
        $('#FATHER_NAME_ERROR').text("Father's name is required");
        console.log("Validation Failed: FATHER_NAME");
        ret = false;
    }
    console.log("FATHER_NAME valid status: " + ret);

// Spouse Name
    if (!spouseName) {
        $('#SPOUSE_NAME_ERROR').text("Spouse name is required");
        console.log("Validation Failed: SPOUSE_NAME");
        ret = false;
    }
    console.log("SPOUSE_NAME valid status: " + ret);

// Pensioner Name
    if (!pensionerName) {
        $('#PENSIONERNAME_ERROR').text("Pensioner name is required");
        console.log("Validation Failed: PENSIONERNAME");
        ret = false;
    }
    console.log("PENSIONERNAME valid status: " + ret);

// Pensioner DOB
    if (!dobP) {
        $('#DOBP_ERROR').text("Pensioner DOB is required");
        console.log("Validation Failed: DOBP");
        ret = false;
    }
    console.log("DOBP valid status: " + ret);

// Pensioner Gender
    if (!genderP) {
        $('#GENDERP_ERROR').text("Pensioner gender is required");
        console.log("Validation Failed: GENDERP");
        ret = false;
    }
    console.log("GENDERP valid status: " + ret);

// Identification Mark
    if (!idMark) {
        $('#IDMARK_ERROR').text("Identification mark is required");
        console.log("Validation Failed: IDMARK");
        ret = false;
    }
    console.log("IDMARK valid status: " + ret);

// Height
    if (!height) {
        $('#HEIGHT_ERROR').text("Height is required");
        console.log("Validation Failed: HEIGHT");
        ret = false;
    }
    console.log("HEIGHT valid status: " + ret);

// Locality
    if (!locality) {
        $('#LOCALITY_ERROR').text("Locality is required");
        console.log("Validation Failed: LOCALITY");
        ret = false;
    }
    console.log("LOCALITY valid status: " + ret);

// PIN
    if (!pin) {
        $('#PIN_ERROR').text("PIN code is required");
        console.log("Validation Failed: PIN");
        ret = false;
    }
    console.log("PIN valid status: " + ret);

// Province
    if (!province) {
        $('#PROVINCE_ERROR').text("Province is required");
        console.log("Validation Failed: PROVINCE");
        ret = false;
    }
    console.log("PROVINCE valid status: " + ret);

// PSD
    if (!psd) {
        $('#PSD_ERROR').text("PSD is required");
        console.log("Validation Failed: PSD");
        ret = false;
    }
    console.log("PSD valid status: " + ret);

// PCD
    if (!pcd) {
        $('#PCD_ERROR').text("PCD is required");
        console.log("Validation Failed: PCD");
        ret = false;
    }
    console.log("PCD valid status: " + ret);

// Gratuity
    if (!gratuity) {
        $('#GRATUITY_ERROR').text("Gratuity is required");
        console.log("Validation Failed: GRATUITY");
        ret = false;
    }
    console.log("GRATUITY valid status: " + ret);

// Office Details
    if (!officeDetails) {
        $('#OFFICE_DETAILS_ERROR').text("Office details are required");
        console.log("Validation Failed: OFFICE_DETAILS");
        ret = false;
    }
    console.log("OFFICE_DETAILS valid status: " + ret);

// Last Designation
    if (!lastDesignation) {
        $('#LAST_DESIGNATION_ERROR').text("Last designation is required");
        console.log("Validation Failed: LAST_DESIGNATION");
        ret = false;
    }
    console.log("LAST_DESIGNATION valid status: " + ret);

// Department Name
    if (!departmentName) {
        $('#DEPARTMENT_NAME_ERROR').text("Department name is required");
        console.log("Validation Failed: DEPARTMENT_NAME");
        ret = false;
    }
    console.log("DEPARTMENT_NAME valid status: " + ret);

// Last Office Address
    if (!lastofficeaddress) {
        $('#LAST_OFFICE_ADDRESS_ERROR').text("Last office address is required");
        console.log("Validation Failed: LAST_OFFICE_ADDRESS");
        ret = false;
    }
    console.log("LAST_OFFICE_ADDRESS valid status: " + ret);

// Category
    if (!category) {
        $('#CATEGORY_ERROR').text("Category is required");
        console.log("Validation Failed: CATEGORY");
        ret = true;
    }
    console.log("CATEGORY valid status: " + ret);

// Pay Matrix
    if (!payMatrix) {
        $('#PAY_MATRIX_ERROR').text("Pay matrix is required");
        console.log("Validation Failed: PAY_MATRIX");
        ret = false;
    }
    console.log("PAY_MATRIX valid status: " + ret);

// Pay Matrix Level
    if (!payMatrixLevel) {
        $('#PAY_MATRIX_LEVEL_ERROR').text("Pay matrix level is required");
        console.log("Validation Failed: PAY_MATRIX_LEVEL");
        ret = false;
    }
    console.log("PAY_MATRIX_LEVEL valid status: " + ret);

// DA
    if (!da) {
        $('#DA_ERROR').text("DA is required");
        console.log("Validation Failed: DA");
        ret = false;
    }
    console.log("DA valid status: " + ret);

// House No
//     if (!houseNo) {
//         $('#HOUSE_NO_ERROR').text("House No is required");
//         console.log("Validation Failed: HOUSE_NO");
//         ret = false;
//     }
//     console.log("HOUSE_NO valid status: " + ret);

// Commutation
    if (!commutation) {
        $('#COMMUTATION_ERROR').text("Commutation is required");
        console.log("Validation Failed: COMMUTATION");
        ret = false;
    }
    console.log("COMMUTATION valid status: " + ret);

// Commission
    if (!commission) {
        $('#COMMISSION_ERROR').text("Commission is required");
        console.log("Validation Failed: COMMISSION");
        ret = false;
    }
    console.log("COMMISSION valid status: " + ret);

// NPA Office
    if (!npaOffice) {
        $('#NPA_OFFICE_ERROR').text("NPA Office is required");
        console.log("Validation Failed: NPA_OFFICE");
        ret = false;
    }
    console.log("NPA_OFFICE valid status: " + ret);

// Basic Pay
    if (!basicPay) {
        $('#BASIC_PAY_ERROR').text("Basic Pay is required");
        console.log("Validation Failed: BASIC_PAY");
        ret = false;
    }
    console.log("BASIC_PAY valid status: " + ret);

// Treasury Name
    if (!treasuryName) {
        $('#TREASURY_NAME_ERROR').text("Treasury name is required");
        console.log("Validation Failed: TREASURY_NAME");
        ret = true;
    }
    console.log("TREASURY_NAME valid status: " + ret);

// Bank Name
    if (!bankName) {
        $('#BANK_NAME_ERROR').text("Bank name is required");
        console.log("Validation Failed: BANK_NAME");
        ret = false;
    }
    console.log("BANK_NAME valid status: " + ret);

// Bank Code
    if (!bankCode) {
        $('#BANK_CODE_ERROR').text("Bank code is required");
        console.log("Validation Failed: BANK_CODE");
        ret = false;
    }
    console.log("BANK_CODE valid status: " + ret);

// IFSC Code
    if (!ifsc) {
        $('#IFSC_ERROR').text("IFSC code is required");
        console.log("Validation Failed: IFSC");
        ret = false;
    }
    console.log("IFSC valid status: " + ret);

// Treasury Code
    if (!treasuryCode) {
        $('#TREASURY_CODE_ERROR').text("Treasury code is required");
        console.log("Validation Failed: TREASURY_CODE");
        ret = false;
    }
    console.log("TREASURY_CODE valid status: " + ret);

// Bank Account Number
    if (!account) {
        $('#ACCOUNT_ERROR').text("Bank account number is required");
        console.log("Validation Failed: ACCOUNT");
        ret = false;
    }
    console.log("ACCOUNT valid status: " + ret);

// PAN Number
    if (!panNo) {
        $('#PAN_NO_ERROR').text("PAN number is required");
        console.log("Validation Failed: PAN_NO");
        ret = false;
    }
    console.log("PAN_NO valid status: " + ret);

    if (!ret) {
        console.warn("Form validation failed. Please check error messages.");
    }
    return ret;
}
    function validateTab2() {
    let ret = true;

    // Clear previous error messages
    $('.error').text('');

    // Get trimmed values
    let amountPercent = $('#WITHHOLD_AMOUNT_PERCENT').val()?.trim();
    let withholdPension = $('#WITHHOLD_PENSION').val()?.trim();

    let provisionalPension = $('#PROVISIONAL_PENSION').val()?.trim();
    let provisionalPensionAmount = $('#PROVISIONAL_PENSION_AMOUNT').val()?.trim();

    let provisionalGratuity = $('#PROVISIONAL_GRATUITY').val()?.trim();
    let provisionalGratuityAmount = $('#PROVISIONAL_GRATUITY_AMOUNT').val()?.trim();

    let stoppedGratuity = $('#STOPPED_GRATUITY').val()?.trim();
    let stoppedGratuityAmount = $('#STOPPED_GRATUITY_AMOUNT').val()?.trim();


    // Withhold Pension
    // if (!withholdPension) {
    //     $('#WITHHOLD_AMOUNT_ERROR').text("Withhold pension selection is required");
    //     ret = false;
    // } else if (withholdPension === 'Y' && !amountPercent) {
    //     $('#WITHHOLD_AMOUNT_ERROR').text("Withhold  is required");
    //     ret = false;
    // }




    // Withhold Pension percent
    if (!withholdPension) {
        $('#WITHHOLD_AMOUNT_PERCENT_ERROR').text("Selection is required");
        ret = false;
    } else if (withholdPension === 'Y' && !amountPercent) {
        $('#WITHHOLD_AMOUNT_PERCENT_ERROR').text("Withhold % is required");
        ret = false;
    }

    // Provisional Pension
    if (!provisionalPension) {
        $('#PROVISIONAL_PENSION_ERROR').text("Provisional pension selection is required");
        ret = false;
    } else if (provisionalPension === 'Y' && !provisionalPensionAmount) {
        $('#PROVISIONAL_PENSION_AMOUNT_ERROR').text("Provisional pension amount is required");
        ret = false;
    }

    // Provisional Gratuity
    if (!provisionalGratuity) {
        $('#PROVISIONAL_GRATUITY_ERROR').text("Provisional gratuity selection is required");
        ret = false;
    } else if (provisionalGratuity === 'Y' && !provisionalGratuityAmount) {
        $('#PROVISIONAL_GRATUITY_AMOUNT_ERROR').text("Provisional gratuity amount is required");
        ret = false;
    }

    // Stopped Gratuity
    if (!stoppedGratuity) {
        $('#STOPPED_GRATUITY_ERROR').text("Stopped gratuity selection is required");
        ret = false;
    } else if (stoppedGratuity === 'Y' && !stoppedGratuityAmount) {
        $('#STOPPED_GRATUITY_AMOUNT_ERROR').text("Stopped gratuity amount is required");
        ret = false;
    }

    return ret;
}

function validateTab3() {
    let isValid = true;
    $('.error').text(''); // clear all errors first

    $('.family-entry').each(function () {
        const $entry = $(this);

        const name = $entry.find('.G_NAME').val()?.trim();
        const dob = $entry.find('.G_DOB').val()?.trim();
        const relation = $entry.find('.G_RELATION').val()?.trim();
        const locality = $entry.find('.G_LOCALITY').val()?.trim();
        const pin = $entry.find('.G_PIN').val()?.trim();
        const state = $entry.find('.G_STATE').val()?.trim();

        if (!name) {
            $entry.find('.G_NAME_ERROR').text('Guardian name is required');
            isValid = false;
        }

        if (!dob) {
            $entry.find('.G_DOB_ERROR').text('G_DOB is required');
            isValid = false;
        }

        if (!relation) {
            $entry.find('.G_RELATION_ERROR').text('G_RELATION is required');
            isValid = false;
        }

        if (!locality) {
            $entry.find('.G_LOCALITY_ERROR').text('G_LOCALITY is required');
            isValid = false;
        }

        if (!pin) {
            $entry.find('.G_PIN_ERROR').text('G_PIN is required');
            isValid = false;
        }

        if (!state) {
            $entry.find('.G_STATE_ERROR').text('G_STATE is required');
            isValid = false;
        }
    });

    return isValid;
}
function validateRegistrationForm() {
    let ret = true;

    // Clear all previous error messages
    $('.error').text('');

    // Get values
    let fullName = $('input[name="fullname"]').val().trim();
    let dob = $('input[name="dob"]').val();
    let phone = $('input[name="phone"]').val().trim();
    let email = $("#email").val();//$('input[name="email"]').val().trim();
    let address = $('input[name="address"]').val().trim();
    let password = $('#reg-psw').val();              // by ID
    let confirmPassword = $('#reg-pswRepeat').val();

    // Full Name
    if (!fullName) {
        $('#FULLNAME_ERROR').text("Full name is required");
        ret = false;
    }

    // Date of Birth
    if (!dob) {
        $('#DOB_ERROR').text("Date of birth is required");
        ret = false;
    }

    // Phone
    if (!phone) {
        $('#PHONE_ERROR').text("Phone number is required");
        ret = false;
    } else if (!/^\d{10}$/.test(phone)) {
        $('#PHONE_ERROR').text("Phone number must be 10 digits");
        ret = false;
    }

    // Email
    if (!email) {
        $('#EMAIL_ERROR').text("Email is required");
        ret = false;
    } else if (!/^\S+@\S+\.\S+$/.test(email)) {
        $('#EMAIL_ERROR').text("Invalid email format");
        ret = false;
    }

    // Address
    if (!address) {
        $('#ADDRESS_ERROR').text("Address is required");
        ret = false;
    }

    // Password
    if (!password) {
        $('#PSW_ERROR').text("Password is required");
        ret = false;
    } else if (password.length < 6) {
        $('#PSW_ERROR').text("Password must be at least 6 characters");
        ret = false;
    }

    // Confirm Password
    if (!confirmPassword) {
        $('#PSW_REPEAT_ERROR').text("Please confirm your password");
        ret = false;
    } else if (password !== confirmPassword) {
        $('#PSW_REPEAT_ERROR').text("Passwords do not match");
        ret = false;
    }

    return ret;
}








