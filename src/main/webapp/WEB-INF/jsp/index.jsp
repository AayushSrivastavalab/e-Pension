<!DOCTYPE html>
<%@ page import="java.util.List" %>
<%@ page import="com.pension.entity.FamilyId" %>
<%@ page import="com.pension.entity.Family" %>
<!DOCTYPE html>
<%@ include file="header.jsp" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html lang="en">
<head>
  <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
  <meta charset="UTF-8">
  <title>ACE ADMIN</title>

  <meta name="description" content="Common UI Features &amp; Elements" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0" />


  <!-- bootstrap & fontawesome -->
  <link rel="stylesheet" href="assets/css/bootstrap.min.css" />
  <link rel="stylesheet" href="assets/font-awesome/4.5.0/css/font-awesome.min.css" />

  <!-- page specific plugin styles -->
  <link rel="stylesheet" href="assets/css/jquery-ui.custom.min.css" />
  <link rel="stylesheet" href="assets/css/jquery.gritter.min.css" />
  <link rel="stylesheet" href="assets/css/jquery-ui.min.css" />

  <!-- text fonts -->
  <link rel="stylesheet" href="assets/css/fonts.googleapis.com.css" />

  <!-- ace styles -->
  <link rel="stylesheet" href="assets/css/ace.min.css" class="ace-main-stylesheet" id="main-ace-style" />

  <!--[if lte IE 9]>
  <link rel="stylesheet" href="assets/css/ace-part2.min.css" class="ace-main-stylesheet" />
  <![endif]-->
  <link rel="stylesheet" href="assets/css/ace-skins.min.css" />
  <link rel="stylesheet" href="assets/css/ace-rtl.min.css" />

  <!--[if lte IE 9]>
  <link rel="stylesheet" href="assets/css/ace-ie.min.css" />
  <![endif]-->

  <!-- inline styles related to this page -->
  <style>
    /* some elements used in demo only */
    .spinner-preview {
      width: 100px;
      height: 100px;
      text-align: center;
      margin-top: 60px;
    }

    .dropdown-preview {
      margin: 0 5px;
      display: inline-block;
    }
    .dropdown-preview  > .dropdown-menu {
      display: block;
      position: static;
      margin-bottom: 5px;
    }
     .section-header {
       font-weight: bold;
       color: maroon;
       text-align: center;
       text-decoration: underline;
       margin-bottom: 20px;
     }

    .form-label {
      font-weight: bold;
    }

    .readonly-input {
      background-color: #f2f2f2;
    }

    .border-box {
      border: 1px solid maroon;
      padding: 20px;
      border-radius: 5px;
      margin-bottom: 30px;
    }
     .family-entry {
       border-top: 2px solid #7DB4D8;
       margin-top: 15px;
       padding-top: 15px;
     }
    .disabled-tab a {
      pointer-events: none;
      color: #aaa !important;
      background-color: #f5f5f5 !important;
      cursor: not-allowed;
    }

  </style>

  <!-- ace settings handler -->
<%--  <script src="static/assets/js/Deduction.js"></script>--%>
  <script src="assets/js/ace-extra.min.js"></script>
  <script src="PENSION/JS/form-validation.js"></script>
  <!-- HTML5shiv and Respond.js for IE8 to support HTML5 elements and media queries -->

  <!--[if lte IE 8]>
  <script src="assets/js/html5shiv.min.js"></script>
  <script src="assets/js/respond.min.js"></script>
  <![endif]-->
</head>

<body class="no-skin">


<div class="main-container ace-save-state" id="main-container">
  <script type="text/javascript">
    try{ace.settings.loadState('main-container')}catch(e){}
  </script>

  <div id="sidebar" class="sidebar responsive                    ace-save-state">
    <script type="text/javascript">
      try{ace.settings.loadState('sidebar')}catch(e){}
    </script>
    <%@ include file="navBar.jsp" %>
  </div>

  <div class="main-content">
    <div class="main-content-inner">
      <div class="breadcrumbs ace-save-state" id="breadcrumbs">
        <ul class="breadcrumb">
          <li>
            <i class="ace-icon fa fa-home home-icon"></i>
            <a href="/dashboard">DASHBOARD</a>
          </li>

          <li>
            <a href="#">PENSIONER DETAILS</a>
          </li>
        </ul><!-- /.breadcrumb -->
      </div>

      <div class="page-content">
        <div class="row">
          <div class="col-xs-12">
            <!-- PAGE CONTENT BEGINS -->
            <div class="row">
              <div class="col-sm-12">
                <div class="tabbable">
                  <ul class="nav nav-tabs padding-12 tab-color-blue background-blue" id="myTab4">
                    <li class="active">
                      <a data-toggle="tab" href="#tab1">PERSONAL DETAILS</a>
                    </li>

                    <li class="disabled-tab">
                      <a href="#tab2" onclick="return false;">DEDUCTIONS</a>
                    </li>

                    <li class="disabled-tab">
                      <a href="#tab5" onclick="return false;">FAMILY DETAILS</a>
                    </li>
                  </ul>


                  <div class="tab-content">
                    <div id="tab1" class="tab-pane in active">

                      <div class="card shadow rounded">
                        <div class="card-header text-center text-white text-uppercase fw-bold " style=" color: #FFFFFF;background: #7DB4D8; padding: 10px; font-size: 15px;">
                          <u>Personal Details</u>
                        </div>
                      </div>

                      <div class="card-body">
                        <div class="row mb-3">

                          <div class="col-md-6">
                            <div class="space"></div>
                            <div class="col-md-4"><label for="EMPLOYEE_ID" class="form-label me-2 mb-0" style="min-width: 120px;">Employee ID</label></div>
                            <div class="col-md-8"><input type="text" class="form-control" id="EMPLOYEE_ID" name="EMPLOYEE_ID" required>
                              <span id="EMPLOYEE_ID_ERROR" class="error text-danger"></span>
                            </div>
                          </div>
                          <div class="col-md-6">
                            <div class="space"></div>
                            <div class="col-md-4"><label>Marital Status</label></div>
                            <div class="col-md-8">
                              <select class="form-control" id="PEN_TYPE" name="PEN_TYPE" required>

                                <option value=""  selected>Select Type of Retirement</option>
                                <option value="Superannuation">Superannuation</option>
                                <option value="Voluntary Retirement">Voluntary Retirement</option>
                                <option value="Compulsory Retirement">Compulsory Retirement</option>
                                <option value="Premature Retirement">Premature Retirement</option>
                                <option value="Invalid Retirement">Invalid Retirement</option>
                                <option value="Retirement on Medical Grounds">Retirement on Medical Grounds</option>
                                <option value="Death while in service">Death while in service</option>
                              </select>
                              <span id="PEN_TYPE_ERROR" class="error text-danger"></span>
                            </div>
                          </div>
                        </div>


                      <div class="row mb-3">
                        <div class="col-md-6">
                          <div class="space"></div>
                          <div class="col-md-4"><label for="EMP_NAME">Employee Name</label></div>
                          <div class="col-md-8"><input type="text" class="form-control" id="EMP_NAME" name="EMP_NAME"><span id="EMP_NAME_ERROR" class="error text-danger"></span></div>

                        </div>
                        <div class="col-md-6">
                          <div class="space"></div>
                          <div class="col-md-4"><label>Marital Status</label></div>
                          <div class="col-md-8">
                            <select class="form-control" id="MARITAL_STATUS" name="MARITAL_STATUS" required>

                              <option value=""  selected>Select your marital status</option>
                              <option value="single">Single</option>
                              <option value="married">Married</option>
                              <option value="divorced">Divorced</option>
                              <option value="widowed">Widowed</option>
                              <option value="separated">Separated</option>
                              <option value="other">Other</option>
                            </select>
                            <span id="MARITAL_STATUS_ERROR" class="error text-danger"></span>
                          </div>
                        </div>
                      </div>



                      <div class="row mb-3">
<%--                          gender--%>
                          <div class="col-md-6">
                            <div class="space"></div>
                            <div class="col-md-4"><label for="GENDER">Gender</label></div>
                           <div class="col-md-8"> <select class="form-control" id="GENDER">
                              <option value="">-- choose gender --</option>
                              <option value="male">Male</option>
                              <option value="female">Female</option>
                              </select>
                             <span id="GENDER_ERROR" class="error text-danger center"></span>
                           </div>
                          </div>

                          <div class="col-md-6">
                            <div class="space"></div>
                            <div class="col-md-4"><label for="DOB">Date of Birth</label></div>
                            <div class="col-md-8">
                            <div class="input-group input-group-sm">
                              <input type="text" id="dob"  class="form-control datepicker" readonly />
                              <span class="input-group-addon"><i class="ace-icon fa fa-calendar"></i></span>
<%--                              <span id="DOB_ERROR" class="error text-danger"></span>--%>
                            </div>
                           </div>
                          </div>
                      </div>
                        <div class="row mb-3">
<%--                          doj--%>
                          <div class="col-md-6">
                            <div class="space"></div>
                            <div class="col-md-4"><label>Date of Joining</label></div>
                             <div class="col-md-8">
                                <div class="input-group input-group-sm">
                                  <input type="text" id="doj"  class="form-control datepicker" readonly/>
                                  <span class="input-group-addon"><i class="ace-icon fa fa-calendar"></i></span>
                                </div>
<%--                               <span id="DOJ_ERROR" class="error text-danger"></span>--%>
                             </div>
                          </div>
<%--                            doR--%>
                            <div class="col-md-6">
                              <div class="space"></div>
                              <div class="col-md-4"><label>Date of Retirement</label></div>
                              <div class="col-md-8">
                                <div class="input-group input-group-sm">
                                <input type="text" id="dor" class="form-control datepicker"  readonly/>
                                <span class="input-group-addon"><i class="ace-icon fa fa-calendar"></i></span></div>
<%--                                <span id="DOR_ERROR" class="error text-danger"></span>--%>
                              </div>
                            </div>
                        </div>

                      <div class="row mb-3">
                        <div class="col-md-6">
                          <div class="space"></div>

                            <div class="col-md-4">
                              <label for="FATHER_NAME">Father/Husband Name</label>
                            </div>
                            <div class="col-md-8">
                              <input type="text" class="form-control" id="FATHER_NAME" name="FATHER_NAME">
                              <span id="FATHER_NAME_ERROR" class="error text-danger"></span>
                            </div>

                        </div>

                          <div class="col-md-6">
                            <div class="space"></div>
                            <div class="col-md-4"><label>Spouse's Name</label></div>
                              <div class="col-md-8"><input type="text" class="form-control" id="SPOUSE_NAME" name="SPOUSE_NAME">
                                <span id="SPOUSE_NAME_ERROR" class="error text-danger"></span></div>
                          </div>
                      </div>


<%--                        SECOND TABS INFO--%>
                        <div class="card shadow rounded">
                          <div class="space"></div>
                          <div class="card-header text-center text-white text-uppercase fw-bold" style="color: #FFFFFF;background: #7DB4D8; padding: 10px; font-size: 15px;">
                            Pensioner Information
                          </div>
                          <div class="card-body">
                              <div class="row mb-6">
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"> <label>Pensioner Name</label></div>
                                  <div class="col-md-8"><input type="text" class="form-control" id="PensionerName" name="PensionerName"><span id="PENSIONERNAME_ERROR" class="error text-danger"></span></div>

                                </div>
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"> <label>Date Of Birth of Pensioner</label></div>
                                  <div class="col-md-8">
                                    <div class="input-group input-group-sm">
                                    <input type="text" id="Dob_P"  name="Dob_P" class="form-control datepicker" readonly/>
                                    <span class="input-group-addon"><i class="ace-icon fa fa-calendar"></i></span></div>
                                    <span id="DOBP_ERROR" class="error text-danger"></span>
                                  </div>
                                </div>
                              </div>

                              <div class="row mb-3">
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4" ><label for="PEN_TYPE">Gender</label></div>
                                  <div class="col-md-8">
                                    <select class="form-select" id="Gender_P" name="Gender_P" required>
                                      <option value="">-- Choose Gender --</option>
                                      <option value="male">Male</option>
                                      <option value="female">Female</option>
                                    </select>
                                    <span id="GENDERP_ERROR" class="error text-danger"></span>
                                  </div>
                                </div>
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"><label>Id Mark </label></div>
                                  <div class="col-md-8"><input type="text" class="form-control" id="Id_Mark" name="Id_Mark"> <span id="IDMARK_ERROR" class="error text-danger"></span></div>

                                </div>
                              </div>

                              <div class="row mb-3">
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"> <label>Height (in inches)</label></div>
                                  <div class="col-md-8"> <input type="number" class="form-control" id="Height" name="Height"><span id="HEIGHT_ERROR" class="error text-danger"></span></div>

                                </div>
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"> <label>Locality </label></div>
                                  <div class="col-md-8"> <input type="text" class="form-control" id="Locality" name="Locality"><span id="LOCALITY_ERROR" class="error text-danger"></span></div>

                                </div>
                              </div>

                              <div class="row mb-3">
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"> <label>PIN </label></div>
                                  <div class="col-md-8"> <input type="text" class="form-control" id="PIN" name="PIN"><span id="PIN_ERROR" class="error text-danger"></span></div>

                                </div>
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"> <label>State</label></div>
                                  <div class="col-md-8"> <input type="text" class="form-control" id="Province" name="Province"><span id="PROVINCE_ERROR" class="error text-danger"></span></div>

                                </div>
                              </div>

                              <div class="row mb-3">
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"><label>Paper Sign Date</label></div>
                                  <div class="col-md-8">
                                    <div class="input-group input-group-sm">
                                      <input type="text" id="PSD" name="PSD" class="form-control datepicker" readonly />
                                      <span class="input-group-addon"><i class="ace-icon fa fa-calendar"></i></span></div>
<%--                                    <span id="PSD_ERROR" class="error text-danger"></span>--%>
                                  </div>
                                </div>
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"> <label>Pension commencement Date*</label></div>
                                  <div class="col-md-8">
                                    <div class="input-group input-group-sm">
                                      <input type="text" id="PCD"  name="PCD"  class="form-control datepicker" readonly />
                                      <span class="input-group-addon"><i class="ace-icon fa fa-calendar"></i></span></div>
<%--                                    <span id="PCD_ERROR" class="error text-danger"></span>--%>
                                  </div>
                                </div>
                              </div>

                              <div class="row mb-3">
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"><label>Eligible for Gratuity* </label></div>
                                  <div class="col-md-8"><input type="text" class="form-control" id="Gratuity" name="Gratuity"><span id="GRATUITY_ERROR" class="error text-danger"></span></div>

                                </div>
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"><label>Office Name</label></div>
                                  <div class="col-md-8"><input type="text" class="form-control" id="Office_DETAILS" name="Office_DETAILS"><span id="OFFICE_DETAILS_ERROR" class="error text-danger"></span></div>

                                </div>
                              </div>
                              <div class="row mb-3">
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"><label>Last Designation</label></div>
                                  <div class="col-md-8"><input type="text" class="form-control" id="Last_Designation" name="Last_Designation"><span id="LAST_DESIGNATION_ERROR" class="error text-danger"></span></div>

                                </div>
                                <div class="col-md-6">
                                  <div class="space"></div>
                                  <div class="col-md-4"><label>Department Name </label></div>
                                  <div class="col-md-8"><input type="text" class="form-control" id="Department_name" name="Department_Name"><span id="DEPARTMENT_NAME_ERROR" class="error text-danger"></span></div>

                                </div>
                              </div>
                            <div class="row mb-3">
                              <div class="col-md-6">
                                <div class="space"></div>
                                <div class="col-md-4"><label>Last Office Address</label></div>
                                <div class="col-md-8"><input type="text" class="form-control" id="Last_Office_Address" name="Last_Office_Address"><span id="LAST_OFFICE_ADDRESS_ERROR" class="error text-danger"></span></div>

                              </div>
<%--                              <div class="col-md-6">--%>
<%--                                <div class="space"></div>--%>
<%--                                <div class="col-md-4"><label>Last Office Locality</label></div>--%>
<%--                                <div class="col-md-8"><input type="text" class="form-control" id="OfficeLocality" name="OfficeLocality">--%>
<%--                                  <span id="HOUSE_NO_ERROR" class="error text-danger"></span>--%>
<%--                                </div>--%>
<%--                              </div>--%>
                            </div>
                          </div>
                        </div>
                      <div class="card shadow rounded">
                        <div class="space"></div>
                        <div class="card-header text-center text-white text-uppercase fw-bold" style=" color: #FFFFFF; background: #7DB4D8; padding: 15px; font-size: 20px;">
                          Basic salary details
                        </div>
                       <div class="card-body">
                          <div class="row mb-3">
                            <div class="space"></div>
                            <div class="col-md-6"><div class="space"></div>
                              <div class="col-md-4"><label>NPA (in case of Doctors)</label></div>
                              <div class="col-md-8"> <input type="text" class="form-control"  id="NPA" name="NPA"> <span id="BASIC_PAY_ERROR" class="error text-danger"></span></div>
                            </div>
                            <div class="col-md-6"><div class="space"></div>
                                <label for="basic_salary_category" class="col-md-4 col-form-label">Basic Salary Category</label>
                              <div class="col-md-8"><input type="text" class="form-control" id="basic_salary_category" name="basic_salary_category"><span id="BASIC_SALARY_CATEGORY_ERROR" class="error text-danger"></span></div>
                            </div>
                          </div>

                          <div class="row mb-3">
                            <div class="col-md-6">
                              <div class="space"></div>
                              <div class="col-md-4"><label>Pay Matrix *</label></div>
                              <div class="col-md-8"><input type="text" class="form-control" id="Pay_Matrix" name="Pay_Matrix"><span id="PAY_MATRIX_ERROR" class="error text-danger"></span></div>

                            </div>
                            <div class="col-md-6">
                              <div class="space"></div>
                              <div class="col-md-4"><label>Pay Matrix Level * </label></div>
                              <div class="col-md-8"><input type="text" class="form-control" id="Pay_Matrix_Level" name="Pay_Matrix_Level"><span id="PAY_MATRIX_LEVEL_ERROR" class="error text-danger"></span></div>

                            </div>
                          </div>

                          <div class="row mb-3">
                            <div class="col-md-6"><div class="space"></div>
                              <div class="col-md-4"><label>D.A. (in %)</label></div>
                                <div class="col-md-8"><input type="text" class="form-control" id="DA" name="DA"><span id="DA_ERROR" class="error text-danger"></span></div>

                            </div>
                            <div class="col-md-6"><div class="space"></div>
                              <div class="col-md-4"><label>Pay Commission</label></div>
                              <div class="col-md-8"><input type="text" class="form-control" id="Pay_Commission" name="Pay_Commission"><span id="COMMISSION_ERROR" class="error text-danger"></span></div>

                            </div>
                          </div>

                          <div class="row mb-3">
                            <div class="col-md-6"><div class="space"></div>
                              <div class="col-md-4">  <label>Commutation (in %)  </label></div>
                              <div class="col-md-8"> <input type="text" class="form-control" id="Commutation" name="Commutation"><span id="COMMUTATION_ERROR" class="error text-danger"></span></div>

                            </div>
                            <div class="col-md-6"><div class="space"></div>
                              <div class="col-md-4"><label>Avg. Basic Pay (last 10 months with grade pay)</label></div>
                              <div class="col-md-8"><input type="text" class="form-control"  id="Basic_Pay" name="Basic_Pay"><span id="NPA_OFFICE_ERROR" class="error text-danger"></span></div>
                            </div>
                          </div>
                      </div>
                        <div class="card shadow rounded">
                          <div class="space"></div>
                          <div class="card-header text-center text-white text-uppercase fw-bold" style="color: #FFFFFF; background: #7DB4D8; padding: 10px; font-size: 15px;">
                            PENSIONER'S DETAILS REQUIRED FOR PAYMENT
                          </div>
                          <div class="card-body">

                              <div class="row mb-3">
                                <div class="col-md-6"><div class="space"></div>
                                  <div class="col-md-4"><label>Treasury Name</label></div>
                                  <div class="col-md-8"><input type="text" class="form-control"  id="Treasury_Name" name="Treasury_Name"><span id="TREASURY_NAME_ERROR" class="error text-danger"></span></div>

                                </div>
                                <div class="col-md-6"><div class="space"></div>
                                  <div class="col-md-4"><label>Bank Name</label></div>
                                  <div class="col-md-8"><input type="text" class="form-control" id="Bank_Name" name="Bank_Name"><span id="BANK_NAME_ERROR" class="error text-danger"></span></div>

                                </div>
                              </div>
                              <div class="row mb-3">
                                <div class="col-md-6"><div class="space"></div>
                                  <div class="col-md-4"><label>Bank Code</label></div>
                                  <div class="col-md-8"><input type="text" class="form-control"id="Bank_Code" name="Bank_Code"><span id="BANK_CODE_ERROR" class="error text-danger"></span></div>

                                </div>
                                <div class="col-md-6"><div class="space"></div>
                                  <div class="col-md-4"><label>Bank IFSC Code</label></div>
                                    <div class="col-md-8" ><input type="text" class="form-control" id="Bank_IFSC_Code" name="Bank_IFSC_Code"><span id="IFSC_ERROR" class="error text-danger"></span></div>

                                </div>
                              </div>
                              <div class="row mb-3">
                                <div class="col-md-6"><div class="space"></div>
                                  <div class="col-md-4"> <label>Treasury Code</label></div>
                                  <div class="col-md-8"><input type="text" class="form-control" id="Treasury_Code" name="Treasury_Code"><span id="TREASURY_CODE_ERROR" class="error text-danger"></span></div>

                                </div>
                                <div class="col-md-6"><div class="space"></div>
                                  <div class="col-md-4"><label>Bank Account No.</label></div>
                                    <div class="col-md-8"><input type="text" class="form-control" id="Bank_Account_No" name="Bank_Account_No"><span id="ACCOUNT_ERROR" class="error text-danger"></span></div>

                                </div>
                              </div>
                              <div class="row mb-3">
                                <div class="col-md-6"><div class="space"></div>
                                  <div class="col-md-4"> <label>PAN No.</label></div>
                                    <div class="col-md-8"><input type="text" class="form-control" id="PAN_No" name="PAN_No"><span id="PAN_NO_ERROR" class="error text-danger"></span></div>

                                </div>
                              </div>


                            </div>
                        </div>
                      </div>
                      <div class="hr hr-double hr-dotted hr18"></div><!-- PAGE CONTENT ENDS -->
                        <div class="d-flex justify-content-end mt-4 gap-2">
                          <!-- Save Button for Tab 1 -->
                          <button id="btnUserInfo" type="button" class="btn btn-sm btn-success">
                            <i class="ace-icon fa fa-save bigger-110"></i> Save Personal Info
                          </button>
                        </div>
                      <div class="space"></div>
                      </div>
                    </div>






<%--                    SECOND TAB-CONTENT--%>
                    <div id="tab2" class="tab-pane">
                      <!-- DEDUCTION Card -->
                      <div class="card shadow rounded">
                        <div class="card-header text-center text-white text-uppercase fw-bold" style="color:#FFFFFF;background: #7DB4D8; padding: 10px; font-size: 15px;">
                          <u>DEDUCTION</u>
                        </div>
                        <div class="card-body">

                          <div class="row mb-3">
                            <div class="col-md-6">
                              <div class="space"></div>
                              <div class="col-md-4">
                                <label>Pension to be Withhold</label>
                              </div>
                              <div class="col-md-8">
                                <select class="form-control" id="WITHHOLD_PENSION" name="WITHHOLD_PENSION">
                                  <option value="">Select</option>
                                  <option value="N">No</option>
                                  <option value="Y">Yes</option>
                                </select>
                              </div>
                            </div>

                            <div class="col-md-6">
                              <div class="space"></div>
                              <div class="col-md-4">
                                <label>Amount (%)</label>
                              </div>
                              <div class="col-md-8">
                                <input type="text" class="form-control" id="WITHHOLD_AMOUNT_PERCENT" name="WITHHOLD_AMOUNT_PERCENT">
                                <span id="WITHHOLD_AMOUNT_PERCENT_ERROR" class="error text-danger"></span>
                              </div>
                            </div>
                          </div>

                          <div class="row mb-3">
                            <div class="col-md-6">
                              <div class="space"></div>
                              <div class="col-md-4">
                                <label>Provisional Pension</label>
                              </div>
                              <div class="col-md-8">
                                <select class="form-control" id="PROVISIONAL_PENSION" name="PROVISIONAL_PENSION">
                                <option value="">Select</option>
                                <option value="N">No</option>
                                <option value="Y">Yes</option>
                              </select>
                                <span id="PROVISIONAL_PENSION_ERROR" class="error text-danger"></span>
                              </div>
                            </div>

                            <div class="col-md-6">
                              <div class="space"></div>
                              <div class="col-md-4">
                                <label>Provisional Pension &#8377;</label>
                              </div>
                              <div class="col-md-8">
                                <input type="text" class="form-control" id="PROVISIONAL_PENSION_AMOUNT" name="PROVISIONAL_PENSION_AMOUNT">
                                <span id="PROVISIONAL_PENSION_AMOUNT_ERROR" class="error text-danger"></span>
                              </div>
                            </div>
                          </div>

                          <div class="row mb-3">
                            <div class="col-md-6">
                              <div class="space"></div>
                              <div class="col-md-4">
                                <label>Provisional Gratuity</label>
                              </div>
                              <div class="col-md-8">
                                <select class="form-control" id="PROVISIONAL_GRATUITY" name="PROVISIONAL_GRATUITY">
                                  <option value="">Select</option>
                                  <option value="N">No</option>
                                  <option value="Y">Yes</option>
                                </select>
                                <span id="PROVISIONAL_GRATUITY_ERROR" class="error text-danger"></span>
                              </div>
                            </div>

                            <div class="col-md-6">
                              <div class="space"></div>
                              <div class="col-md-4">
                                <label>Provisional Gratuity &#8377;</label>
                              </div>
                              <div class="col-md-8">
                                <input type="text" class="form-control" id="PROVISIONAL_GRATUITY_AMOUNT" name="PROVISIONAL_GRATUITY_AMOUNT">
                                <span id="PROVISIONAL_GRATUITY_AMOUNT_ERROR" class="error text-danger"></span>
                              </div>

                            </div>
                          </div>

                          <div class="row mb-3">
                            <div class="col-md-6">
                              <div class="space"></div>
                              <div class="col-md-4">
                                <label>Stopped Gratuity</label>
                              </div>
                              <div class="col-md-8">
                                <select class="form-control" id="STOPPED_GRATUITY" name="STOPPED_GRATUITY">
                                  <option value="">Select</option>
                                  <option value="N">No</option>
                                  <option value="Y">Yes</option>
                                </select>
                                <span id="STOPPED_GRATUITY_ERROR" class="error text-danger"></span>
                              </div>
                            </div>

                            <div class="col-md-6">
                              <div class="space"></div>
                              <div class="col-md-4">
                                <label>Stopped Gratuity &#8377;</label>
                              </div>
                              <div class="col-md-8">
                                <!-- Amount -->
                                <input type="text" class="form-control" id="STOPPED_GRATUITY_AMOUNT" name="STOPPED_GRATUITY_AMOUNT">
                                <span id="STOPPED_GRATUITY_AMOUNT_ERROR" class="error text-danger"></span>
                              </div>
                            </div>
                          </div>

                        </div>
                      </div>
                      <div class="space"></div>
                      <div class="center">
                      <button id="saveTab2Btn" type="button" class="btn btn-sm btn-primary">
                        <i class="ace-icon fa fa-check bigger-110"></i> Save Deduction Info
                      </button>
                    </div>
                    </div>
<%--                    5th tab-content--%>
                      <div id="tab5" class="tab-pane">
                        <div class="card-body">
                          <div id="family-details-container">
                            <div class="row mb-2 family-entry">
                              <div class="col-md-1">
                                <div class="label-title">SN.</div>
                                <input type="text" class="form-control sno-field" value="1" readonly>
                              </div>

                              <div class="col-md-2">
                                <div class="label-title">Name</div>
                                <input type="text" class="form-control mb-2 G_NAME" name="G_NAME">
                                <span class="G_NAME_ERROR error text-danger"></span>

                                <div class="label-title">House/Locality</div>
                                <input type="text" class="form-control mb-2 G_LOCALITY" name="G_LOCALITY">
                                <span class="G_LOCALITY_ERROR error text-danger"></span>

                                <div class="label-title">PIN</div>
                                <input type="text" class="form-control mb-2 G_PIN" name="G_PIN">
                                <span class="G_PIN_ERROR error text-danger"></span>

                                <div class="label-title">State/Province</div>
                                <input type="text" class="form-control G_STATE" name="G_STATE">
                                <span class="G_STATE_ERROR error text-danger"></span>
                              </div>

                              <div class="col-md-2">
                                <div class="label-title">DOB</div>
                                <input type="text" class="datepicker form-control G_DOB " name="G_DOB" readonly>
                                <i class="ace-icon fa fa-calendar"></i>
                                <span class="G_DOB_ERROR error text-danger"></span>
                              </div>

                              <div class="col-md-2">
                                <div class="label-title">Relation</div>
                                <input type="text" class="form-control G_RELATION" name="G_RELATION">
                                <span class="G_RELATION_ERROR error text-danger"></span>
                              </div>

                              <div class="col-md-2">
                                <div class="label-title">Status</div>
                                <input type="text" class="form-control">
                              </div>
                            </div>
                          </div>

                          <div class="text-center mt-3">
                            <button id="saveTab3Btn" type="button" class="btn btn-sm btn-primary">
                              <i class="ace-icon fa fa-check bigger-110"></i> Save Family Info
                            </button>
                          </div>
                        </div>

                        <div class="col-mb-4">
                          <button type="button" id="add-family-btn" class="btn btn-success">
                            <i class="fa fa-plus"></i> Add More
                          </button>
                        </div>
                      </div>
                    </div>
                </div>
              </div>
            </div>
           </div>
        </div>
      </div>
    </div>
  </div>
</div>


  <div class="footer">
    <div class="footer">
      <div class="footer-inner">
        <div class="footer-content">
      <span class="bigger-120">
        Pension Management Portal &copy; 2025
      </span>

          <span class="action-buttons float-end">
        <a href="#">
          <i class="ace-icon fa fa-twitter-square text-info bigger-150"></i>
        </a>

        <a href="#">
          <i class="ace-icon fa fa-facebook-square text-primary bigger-150"></i>
        </a>

        <a href="#">
          <i class="ace-icon fa fa-rss-square orange bigger-150"></i>
        </a>
      </span>
        </div>
      </div>
    </div>
    <a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse">
    <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
  </a>
</div><!-- /.main-container -->

<!-- basic scripts -->

<!--[if !IE]> -->
<script src="assets/js/jquery-2.1.4.min.js"></script>

<!-- <![endif]-->

<!--[if IE]>
<script src="assets/js/jquery-1.11.3.min.js"></script>
<![endif]-->
<script type="text/javascript">
  if('ontouchstart' in document.documentElement) document.write("<script src='assets/js/jquery.mobile.custom.min.js'>"+"<"+"/script>");
</script>
<script src="assets/js/bootstrap.min.js"></script>

<!-- page specific plugin scripts -->

<!--[if lte IE 8]>
<script src="assets/js/excanvas.min.js"></script>
<![endif]-->
<script src="assets/js/jquery-ui.custom.min.js"></script>
<script src="assets/js/jquery-ui.min.js"></script>
<script src="assets/js/jquery.ui.touch-punch.min.js"></script>
<script src="assets/js/bootbox.js"></script>
<script src="assets/js/jquery.easypiechart.min.js"></script>
<script src="assets/js/jquery.gritter.min.js"></script>
<script src="assets/js/spin.js"></script>
<!-- ace scripts -->
<script src="assets/js/ace-elements.min.js"></script>
<script src="assets/js/ace.min.js"></script>


<!-- inline scripts related to this page -->
<script type="text/javascript">

  function updateSerialNumbers() {
    $('.family-entry').each(function(index) {
      $(this).find('.sno-field').val(index + 1);
    });
  }

  jQuery(function($) {

    $('#myTab a[data-toggle="tab"]').on('shown.bs.tab', function (e) {

    })


    /**
     //go to next tab, without user clicking
     $('#myTab > .active').next().find('> a').trigger('click');
     */


    $('#accordion-style').on('click', function(ev){
      let target = $('input', ev.target);
      let which = parseInt(target.val());
      if(which == 2) $('#accordion').addClass('accordion-style2');
      else $('#accordion').removeClass('accordion-style2');
    });

    //$('[href="#collapseTwo"]').trigger('click');


    $('.easy-pie-chart.percentage').each(function(){
      $(this).easyPieChart({
        barColor: $(this).data('color'),
        trackColor: '#EEEEEE',
        scaleColor: false,
        lineCap: 'butt',
        lineWidth: 8,
        animate: ace.vars['old_ie'] ? false : 1000,
        size:75
      }).css('color', $(this).data('color'));
    });

    $('[data-rel=tooltip]').tooltip();
    $('[data-rel=popover]').popover({html:true});


    $('#gritter-regular').on(ace.click_event, function(){
      $.gritter.add({
        title: 'This is a regular notice!',
        text: 'This will fade out after a certain amount of time. Vivamus eget tincidunt velit. Cum sociis natoque penatibus et <a href="#" class="blue">magnis dis parturient</a> montes, nascetur ridiculus mus.',
        image: 'assets/images/avatars/avatar1.png', //in Ace demo ./dist will be replaced by correct assets path
        sticky: false,
        time: '',
        class_name: (!$('#gritter-light').get(0).checked ? 'gritter-light' : '')
      });

      return false;
    });

    $('#gritter-sticky').on(ace.click_event, function(){
      var unique_id = $.gritter.add({
        title: 'This is a sticky notice!',
        text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vivamus eget tincidunt velit. Cum sociis natoque penatibus et <a href="#" class="red">magnis dis parturient</a> montes, nascetur ridiculus mus.',
        image: 'assets/images/avatars/avatar.png',
        sticky: true,
        time: '',
        class_name: 'gritter-info' + (!$('#gritter-light').get(0).checked ? ' gritter-light' : '')
      });

      return false;
    });


    $('#gritter-without-image').on(ace.click_event, function(){
      $.gritter.add({
        // (string | mandatory) the heading of the notification
        title: 'This is a notice without an image!',
        // (string | mandatory) the text inside the notification
        text: 'This will fade out after a certain amount of time. Vivamus eget tincidunt velit. Cum sociis natoque penatibus et <a href="#" class="orange">magnis dis parturient</a> montes, nascetur ridiculus mus.',
        class_name: 'gritter-success' + (!$('#gritter-light').get(0).checked ? ' gritter-light' : '')
      });

      return false;
    });


    $('#gritter-max3').on(ace.click_event, function(){
      $.gritter.add({
        title: 'This is a notice with a max of 3 on screen at one time!',
        text: 'This will fade out after a certain amount of time. Vivamus eget tincidunt velit. Cum sociis natoque penatibus et <a href="#" class="green">magnis dis parturient</a> montes, nascetur ridiculus mus.',
        image: 'assets/images/avatars/avatar3.png', //in Ace demo ./dist will be replaced by correct assets path
        sticky: false,
        before_open: function(){
          if($('.gritter-item-wrapper').length >= 3)
          {
            return false;
          }
        },
        class_name: 'gritter-warning' + (!$('#gritter-light').get(0).checked ? ' gritter-light' : '')
      });

      return false;
    });


    $('#gritter-center').on(ace.click_event, function(){
      $.gritter.add({
        title: 'This is a centered notification',
        text: 'Just add a "gritter-center" class_name to your $.gritter.add or globally to $.gritter.options.class_name',
        class_name: 'gritter-info gritter-center' + (!$('#gritter-light').get(0).checked ? ' gritter-light' : '')
      });

      return false;
    });

    $('#gritter-error').on(ace.click_event, function(){
      $.gritter.add({
        title: 'This is a warning notification',
        text: 'Just add a "gritter-light" class_name to your $.gritter.add or globally to $.gritter.options.class_name',
        class_name: 'gritter-error' + (!$('#gritter-light').get(0).checked ? ' gritter-light' : '')
      });

      return false;
    });


    $("#gritter-remove").on(ace.click_event, function(){
      $.gritter.removeAll();
      return false;
    });


    ///////


    $("#bootbox-regular").on(ace.click_event, function() {
      bootbox.prompt("What is your name?", function(result) {
        if (result === null) {

        } else {

        }
      });
    });

    $("#bootbox-confirm").on(ace.click_event, function() {
      bootbox.confirm("Are you sure?", function(result) {
        if(result) {
          //
        }
      });
    });

    /**
     $("#bootbox-confirm").on(ace.click_event, function() {
					bootbox.confirm({
						message: "Are you sure?",
						buttons: {
						  confirm: {
							 label: "OK",
							 className: "btn-primary btn-sm",
						  },
						  cancel: {
							 label: "Cancel",
							 className: "btn-sm",
						  }
						},
						callback: function(result) {
							if(result) alert(1)
						}
					  }
					);
				});
     **/


    $("#bootbox-options").on(ace.click_event, function() {
      bootbox.dialog({
        message: "<span class='bigger-110'>I am a custom dialog with smaller buttons</span>",
        buttons:
                {
                  "success" :
                          {
                            "label" : "<i class='ace-icon fa fa-check'></i> Success!",
                            "className" : "btn-sm btn-success",
                            "callback": function() {
                              //Example.show("great success");
                            }
                          },
                  "danger" :
                          {
                            "label" : "Danger!",
                            "className" : "btn-sm btn-danger",
                            "callback": function() {
                              //Example.show("uh oh, look out!");
                            }
                          },
                  "click" :
                          {
                            "label" : "Click ME!",
                            "className" : "btn-sm btn-primary",
                            "callback": function() {
                              //Example.show("Primary button");
                            }
                          },
                  "button" :
                          {
                            "label" : "Just a button...",
                            "className" : "btn-sm"
                          }
                }
      });
    });



    $('#spinner-opts small').css({display:'inline-block', width:'60px'})

    var slide_styles = ['', 'green','red','purple','orange', 'dark'];
    var ii = 0;
    $("#spinner-opts input[type=text]").each(function() {
      var $this = $(this);
      $this.hide().after('<span />');
      $this.next().addClass('ui-slider-small').
      addClass("inline ui-slider-"+slide_styles[ii++ % slide_styles.length]).
      css('width','125px').slider({
        value:parseInt($this.val()),
        range: "min",
        animate:true,
        min: parseInt($this.attr('data-min')),
        max: parseInt($this.attr('data-max')),
        step: parseFloat($this.attr('data-step')) || 1,
        slide: function( event, ui ) {
          $this.val(ui.value);
          spinner_update();
        }
      });
    });



    //CSS3 spinner
    $.fn.spin = function(opts) {
      this.each(function() {
        var $this = $(this),
                data = $this.data();

        if (data.spinner) {
          data.spinner.stop();
          delete data.spinner;
        }
        if (opts !== false) {
          data.spinner = new Spinner($.extend({color: $this.css('color')}, opts)).spin(this);
        }
      });
      return this;
    };

    function spinner_update() {
      var opts = {};
      $('#spinner-opts input[type=text]').each(function() {
        opts[this.name] = parseFloat(this.value);
      });
      opts['left'] = 'auto';
      $('#spinner-preview').spin(opts);
    }



    $('#id-pills-stacked').removeAttr('checked').on('click', function(){
      $('.nav-pills').toggleClass('nav-stacked');
    });






    ///////////
    $(document).one('ajaxloadstart.page', function(e) {
      $.gritter.removeAll();
      $('.modal').modal('hide');
    });


  });
  $(function() {
    $("#tabs").tabs();
  });
  $(function () {
    const $tabs = $("#tabs").tabs({
      active: 0,
      disabled: [1, 2, 3]
    });
    $tabs.on("tabsactivate", function (event, ui) {
      const activeIndex = $tabs.tabs("option", "active");
      console.log("Active Tab Index:", activeIndex);
    });
    $("#btnUserInfo").click(function () {
      let current = $tabs.tabs("option", "active");
      let total = $("#tabs ul li").length;

      if (current < total - 1) {
        $tabs.tabs("enable", current + 1);
        $tabs.tabs("option", "active", current + 1);
      }
    });
  });
  $(document).ready(function () {

    // Initialize datepicker globally
    function initializeDatePickers() {
      $(".datepicker").datepicker({
        dateFormat: "dd/mm/yy",
        changeMonth: true,
        changeYear: true,
        yearRange: "1900:+0",
        defaultDate: "-30y"
      });
    }

    initializeDatePickers(); // Initial call on page load

    // ----- TAB 1 Button -----
    $("#btnUserInfo").click(function (event) {
      event.preventDefault();
      alert("btn clicked");

      var validate = validateTab1();
      console.log("validate : " + validate)

      if (validate) {
        const formData = {
          penType: $('#PEN_TYPE').val()?.trim(),
          employeeId: $('#EMPLOYEE_ID').val()?.trim(),
          empName: $('#EMP_NAME').val()?.trim(),
          maritalStatus: $('#MARITAL_STATUS').val()?.trim(),
          gender: $('#GENDER').val()?.trim(),

          dob: $('#dob').val(),
          doj: $('#doj').val(),
          dor: $('#dor').val(),

          fatherName: $('#FATHER_NAME').val()?.trim(),
          spouseName: $('#SPOUSE_NAME').val()?.trim(),
          pensionerName: $('#PensionerName').val()?.trim(),
          dobP: $('#Dob_P').val(),
          genderP: $('#Gender_P').val()?.trim(),
          idMark: $('#Id_Mark').val()?.trim(),
          height: $('#Height').val()?.trim(),
          locality: $('#Locality').val()?.trim(),
          pin: $('#PIN').val()?.trim(),
          province: $('#Province').val()?.trim(),

          psd: $('#PSD').val(),
          pcd: $('#PCD').val(),

          gratuity: $('#Gratuity').val()?.trim(),
          officeDetails: $('#Office_DETAILS').val()?.trim(),
          lastDesignation: $('#Last_Designation').val()?.trim(),
          departmentName: $('#Department_name').val()?.trim(),
          lastofficeaddress: $('#Last_Office_Address').val()?.trim(),
          category: $('#basic_salary_category').val()?.trim(),
          payMatrix: $('#Pay_Matrix').val()?.trim(),
          payMatrixLevel: $('#Pay_Matrix_Level').val()?.trim(),
          da: $('#DA').val()?.trim(),
          // lastofficelocality: $('#OfficeLocality').val()?.trim(),
          commutation: $('#Commutation').val()?.trim(),
          commission: $('#Pay_Commission').val()?.trim(),
          npaOffice: $('#NPA').val()?.trim(),
          basicPay: $('#Basic_Pay').val()?.trim(),
          bankName: $('#Bank_Name').val()?.trim(),
          bankCode: $('#Bank_Code').val()?.trim(),
          ifsc: $('#Bank_IFSC_Code').val()?.trim(),
          treasuryName: $('#Treasury_Name').val()?.trim(),
          treasuryCode: $('#Treasury_Code').val()?.trim(),
          account: $('#Bank_Account_No').val()?.trim(),
          panNo: $('#PAN_No').val()?.trim()
        };

        console.log("formData", JSON.stringify(formData));

        $.ajax({
          url: 'saveUserInfo',
          type: 'POST',
          contentType: 'application/json',
          data: JSON.stringify(formData),
          success: function () {
            // Enable tab 2 and tab 3
            $("li.disabled-tab").each(function () {
              $(this).removeClass("disabled-tab");
              $(this).find("a").css({
                "pointer-events": "auto",
                "color": "", // revert to default
                "background-color": "",
                "cursor": "pointer"
              });
              $(this).find("a").attr("onclick", ""); // allow clicking
            });

            // Optionally switch to the next tab automatically
            $('a[href="#tab2"]').tab('show');
            alert("User info saved successfully.");
          },
          error: function (xhr, status, error) {
            alert("Error saving user info: " + error);
          }
        });
      }
    });

    // ----- TAB 2 Button -----
    $('#saveTab2Btn').click(function (event) {
      event.preventDefault();
      alert("btn saveTab2Btn");

      var validate = validateTab2();
      console.log("validate : " + validate)

      if (validate) {
        const formData = {
          employeeId: $('#EMPLOYEE_ID').val()?.trim(),
          withholdPension: $('#WITHHOLD_PENSION').val()?.trim(),
          amountPercent: $('#WITHHOLD_AMOUNT_PERCENT').val()?.trim(),
          provisionalPension: $('#PROVISIONAL_PENSION').val()?.trim(),
          provisionalPensionAmount: $('#PROVISIONAL_PENSION_AMOUNT').val()?.trim(),
          provisionalGratuity: $('#PROVISIONAL_GRATUITY').val()?.trim(),
          provisionalGratuityAmount: $('#PROVISIONAL_GRATUITY_AMOUNT').val()?.trim(),
          stoppedGratuity: $('#STOPPED_GRATUITY').val()?.trim(),
          stoppedGratuityAmount: $('#STOPPED_GRATUITY_AMOUNT').val()?.trim()
        };

        console.log("formData", JSON.stringify(formData));

        $.ajax({
          url: 'saveDeduction',
          type: 'POST',
          contentType: 'application/json',
          data: JSON.stringify(formData),
          success: function () {
            $("li.disabled-tab").each(function () {
              $(this).removeClass("disabled-tab");
              $(this).find("a").css({
                "pointer-events": "auto",
                "color": "", // revert to default
                "background-color": "",
                "cursor": "pointer"
              });
              $(this).find("a").attr("onclick", ""); // allow clicking
            });

            // Optionally switch to the next tab automatically
            $('a[href="#tab5"]').tab('show');
            alert("Deduction info saved successfully.");
          },
          error: function (xhr) {
            alert("Error: " + xhr.responseText);
          }
        });
      }
    });

    // ----- TAB 3 Button -----
    let familyCounter = 1;

    $('#add-family-btn').click(function () {
      let newEntry = $('.family-entry:first').clone();

      // Clear all input values
      newEntry.find('input').val('');
      newEntry.find('.sno-field').val(familyCounter + 1);

      // Update IDs and names uniquely for each cloned field
      newEntry.find('.G_NAME').attr('id', `G_NAME_${familyCounter}`).attr('name', `G_NAME_${familyCounter}`);
      newEntry.find('.G_DOB')
              .attr('id', `G_DOB_${familyCounter}`)
              .attr('name', `G_DOB_${familyCounter}`)
              .removeClass('hasDatepicker')
              .datepicker({
                dateFormat: "dd/mm/yy",
                changeMonth: true,
                changeYear: true,
                yearRange: "1900:+0",
                defaultDate: "-30y"
              });
      newEntry.find('.G_RELATION').attr('id', `G_RELATION_${familyCounter}`).attr('name', `G_RELATION_${familyCounter}`);
      newEntry.find('.G_LOCALITY').attr('id', `G_LOCALITY_${familyCounter}`).attr('name', `G_LOCALITY_${familyCounter}`);
      newEntry.find('.G_PIN').attr('id', `G_PIN_${familyCounter}`).attr('name', `G_PIN_${familyCounter}`);
      newEntry.find('.G_STATE').attr('id', `G_STATE_${familyCounter}`).attr('name', `G_STATE_${familyCounter}`);

      // Append to the container
      $('#family-details-container').append(newEntry);
      familyCounter++;
      updateSerialNumbers();
    });

    $('#saveTab3Btn').click(function (event) {
      event.preventDefault();

      let familyData = [];

      $('.family-entry').each(function () {
        const entry = {
          employeeId: $('#EMPLOYEE_ID').val()?.trim(),
          guardianName: $(this).find('.G_NAME').val()?.trim(),
          guardianDOB: $(this).find('.G_DOB').val()?.trim(),
          guardianRelation: $(this).find('.G_RELATION').val()?.trim(),
          guardianLocality: $(this).find('.G_LOCALITY').val()?.trim(),
          guardianPIN: $(this).find('.G_PIN').val()?.trim(),
          guardianState: $(this).find('.G_STATE').val()?.trim()
        };
        familyData.push(entry);
      });

      const formData = {
        employeeId: $('#EMPLOYEE_ID').val()?.trim(),
        familyMembers: familyData
      };

      console.log("formData:", formData);

      $.ajax({
        url: 'saveFamily',
        type: 'POST',
        contentType: 'application/json',
        data: JSON.stringify(formData),
        success: function () {
          alert("Saved successfully!");
        },
        error: function (xhr) {
          alert("Error: " + xhr.responseText);
        }
      });
    });


  });




  $(document).ready(function () {
    $("#Bank_IFSC_Code").on("blur", function () {
      let ifsc = $(this).val().trim();
      if (ifsc.length === 11) {
        $.ajax({
          url: "https://ifsc.razorpay.com/" + ifsc,
          type: "GET",
          success: function (data) {
            $("#Bank_Name").val(data.BANK);
            $("#Bank_Code").val(data.BRANCH);
            $("#Treasury_Name").val(data.ADDRESS); // just an example
          },
          error: function () {
            alert("Invalid IFSC code or failed to fetch bank details.");
            $("#Bank_Name").val("");
            $("#Bank_Code").val("");
            $("#Treasury_Name").val("");
          }
        });
      }
    });
   });

  $(document).ready(function () {
    // Function to enable/disable fields based on dropdown selection
    function toggleAmountField(selectId, amountFieldId) {
      const value = $("#" + selectId).val();
      if (value === "N") {
        $("#" + amountFieldId).prop("disabled", true).val('0');
      } else {
        $("#" + amountFieldId).prop("disabled", false);
      }
    }
    $("#WITHHOLD_PENSION").change(function (){
      toggleAmountField("WITHHOLD_PENSION","WITHHOLD_AMOUNT_PERCENT");
    });

    // Attach change events
    $("#PROVISIONAL_PENSION").change(function () {
      toggleAmountField("PROVISIONAL_PENSION", "PROVISIONAL_PENSION_AMOUNT");
    });

    $("#PROVISIONAL_GRATUITY").change(function () {
      toggleAmountField("PROVISIONAL_GRATUITY", "PROVISIONAL_GRATUITY_AMOUNT");
    });

    $("#STOPPED_GRATUITY").change(function () {
      toggleAmountField("STOPPED_GRATUITY", "STOPPED_GRATUITY_AMOUNT");
    });

    // Optional: Trigger once on page load to initialize correct state
    $("#PROVISIONAL_PENSION").trigger('change');
    $("#PROVISIONAL_GRATUITY").trigger('change');
    $("#STOPPED_GRATUITY").trigger('change');
  });


        </script>

<script>
  $(document).ready(function() {
    $('#EMPLOYEE_ID').on('blur', function() {
      var empId = $(this).val().trim();
      if (empId === '') return;

      $.ajax({
        type: 'POST',
        url: '/getPersonalExitingDetails',
        data: { empId: empId },
        dataType: 'json',
        success: function(response) {
          var personal = response.personal || {};
          var deduction = response.deduction || {};
          var families = response.families || [];

          // Populate personal details
          $('#EMP_NAME').val(personal.empName || '');
          $('#FATHER_NAME').val(personal.fatherName || '');
          $('#SPOUSE_NAME').val(personal.spouseName || '');
          $('#dob').val(personal.dob || '');
          $('#doj').val(personal.doj || '');
          $('#dor').val(personal.dor || '');
          $('#PensionerName').val(personal.pensionerName || '');
          $('#Dob_P').val(personal.dobP || '');
          $('#Gender_P').val(personal.genderP || '');
          $('#Id_Mark').val(personal.idMark || '');
          $('#Height').val(personal.height || '');
          $('#Locality').val(personal.locality || '');
          $('#PIN').val(personal.pin || '');
          $('#Province').val(personal.province || '');
          $('#PSD').val(personal.psd || '');
          $('#PCD').val(personal.pcd || '');
          $('#Gratuity').val(personal.gratuity || '');
          $('#Office_DETAILS').val(personal.officeDetails || '');
          $('#Last_Designation').val(personal.lastDesignation || '');
          $('#Department_name').val(personal.departmentName || '');
          $('#Last_Office_Address').val(personal.lastofficeaddress || '');
          // $('#OfficeLocality').val(personal.lastofficelocality || '');
          $('#basic_salary_category').val(personal.category || '');
          $('#Pay_Matrix').val(personal.payMatrix || '');
          $('#Pay_Matrix_Level').val(personal.payMatrixLevel || '');
          $('#DA').val(personal.da || '');
          $('#Commutation').val(personal.commutation || '');
          $('#Pay_Commission').val(personal.commission || '');
          $('#Basic_Pay').val(personal.basicPay || '');
          $('#NPA').val(personal.npaOffice || '');
          $('#Treasury_Name').val(personal.treasuryName || '');
          $('#Bank_Name').val(personal.bankName || '');
          $('#Bank_Code').val(personal.bankCode || '');
          $('#Bank_IFSC_Code').val(personal.ifsc || '');
          $('#Treasury_Code').val(personal.treasuryCode || '');
          $('#Bank_Account_No').val(personal.account || '');
          $('#PAN_No').val(personal.panNo || '');
          $('#PEN_TYPE').val(personal.penType || '');
          $('#MARITAL_STATUS').val(personal.maritalStatus || '');
          $('#GENDER').val(personal.gender || '');

          // Populate deduction details
          console.log("Deduction Details:");
          console.log("WITHHOLD_PENSION:", deduction.withholdPension);
          console.log("WITHHOLD_AMOUNT_PERCENT:", deduction.amountPercent);
          console.log("PROVISIONAL_PENSION:", deduction.provisionalPension);
          console.log("PROVISIONAL_PENSION_AMOUNT:", deduction.provisionalPensionAmount);
          console.log("PROVISIONAL_GRATUITY:", deduction.provisionalGratuity);
          console.log("PROVISIONAL_GRATUITY_AMOUNT:", deduction.provisionalGratuityAmount);
          console.log("STOPPED_GRATUITY:", deduction.stoppedGratuity);
          console.log("STOPPED_GRATUITY_AMOUNT:", deduction.stoppedGratuityAmount);

          $('#WITHHOLD_PENSION').val(deduction.withholdPension || '');
          $('#WITHHOLD_AMOUNT_PERCENT').val(deduction.amountPercent || '0');
          $('#PROVISIONAL_PENSION').val(deduction.provisionalPension || '');
          $('#PROVISIONAL_PENSION_AMOUNT').val(deduction.provisionalPensionAmount || '0');
          $('#PROVISIONAL_GRATUITY').val(deduction.provisionalGratuity || '');
          $('#PROVISIONAL_GRATUITY_AMOUNT').val(deduction.provisionalGratuityAmount || '0');
          $('#STOPPED_GRATUITY').val(deduction.stoppedGratuity || '');
          $('#STOPPED_GRATUITY_AMOUNT').val(deduction.stoppedGratuityAmount || '0');

          // Handle family details
          var $container = $('#family-details-container');
          // $container.empty();

          if (Array.isArray(families) && families.length > 0) {
            families.forEach(function(family, index) {
              // Extract values with safety checks
              const sn = index + 1;
              const guardianName = family?.id?.guardianName || '';
              const guardianDOB = family?.guardianDOB || '';
              const guardianRelation = family?.guardianRelation || '';
              const guardianLocality = family?.guardianLocality || '';
              const guardianPIN = family?.guardianPIN || '';
              const guardianState = family?.guardianState || '';

              // Log values before setting
              <%--console.log(`Family #${sn}`);--%>
              <%--console.log("Guardian Name:", guardianName);--%>
              <%--console.log("DOB:", guardianDOB);--%>
              <%--console.log("Relation:", guardianRelation);--%>
              <%--console.log("Locality:", guardianLocality);--%>
              <%--console.log("PIN:", guardianPIN);--%>
              <%--console.log("State:", guardianState);--%>


const entryHtml =
                      "<div class='row mb-2 family-entry p-2 border rounded bg-light'>" +

                      "<div class='col-md-1'>" +
                      "<div class='label-title'>SN.</div>" +
                      "<input type='text' class='form-control sno-field' value='" + sn + "' readonly>" +
                      "</div>" +

                      "<div class='col-md-2'>" +
                      "<div class='label-title'>Name</div>" +
                      "<input type='text' class='form-control mb-2 G_NAME' name='G_NAME' value='" + guardianName + "'>" +
                      "<span class='G_NAME_ERROR error text-danger'></span>" +

                      "<div class='label-title'>House/Locality</div>" +
                      "<input type='text' class='form-control mb-2 G_LOCALITY' name='G_LOCALITY' value='" + guardianLocality + "'>" +
                      "<span class='G_LOCALITY_ERROR error text-danger'></span>" +

                      "<div class='label-title'>Street/Dist/PIN</div>" +
                      "<input type='text' class='form-control mb-2 G_PIN' name='G_PIN' value='" + guardianPIN + "'>" +
                      "<span class='G_PIN_ERROR error text-danger'></span>" +

                      "<div class='label-title'>State/Province</div>" +
                      "<input type='text' class='form-control G_STATE' name='G_STATE' value='" + guardianState + "'>" +
                      "<span class='G_STATE_ERROR error text-danger'></span>" +
                      "</div>" +

                      "<div class='col-md-2'>" +
                      "<div class='label-title'>DOB</div>" +
                      "<input type='text' class='datepicker form-control G_DOB' name='G_DOB' value='" + guardianDOB + "' readonly>" +
                      "<i class='ace-icon fa fa-calendar'></i>" +
                      "<span class='G_DOB_ERROR error text-danger'></span>" +
                      "</div>" +

                      "<div class='col-md-2'>" +
                      "<div class='label-title'>Relation</div>" +
                      "<input type='text' class='form-control G_RELATION' name='G_RELATION' value='" + guardianRelation + "'>" +
                      "<span class='G_RELATION_ERROR error text-danger'></span>" +
                      "</div>" +

                      "<div class='col-md-2'>" +
                      "<div class='label-title'>Status</div>" +
                      "<input type='text' class='form-control'>" +
                      "</div>" +

                      "<div class='col-md-1'>" +
                      "<div class='label-title'>N</div>" +
                      "<input type='text' class='form-control'>" +
                      "</div>" +

                      "<div class='col-md-2'>" +
                      "<div class='label-title'>Type</div>" +
                      "<input type='text' class='form-control'>" +
                      "</div>" +

                      "</div>";

              $('#family-details-container').append(entryHtml);
            });

            // Optional: initialize datepicker again
            $('.datepicker').datepicker({
              format: 'dd/mm/yyyy',
              autoclose: true
            });
          }
         else {
            $container.append('<p class="text-muted">No family details found.</p>');
          }
        }
        ,
           error: function(xhr, status, error) {
          alert('Error fetching employee details.');
        }
      });
    });
  });


</script>

</body>
</html>
