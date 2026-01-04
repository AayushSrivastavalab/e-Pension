<%@ page import="java.util.List" %>
<%@ page import="com.pension.entity.FamilyId" %>
<%@ page import="com.pension.entity.Family" %>
<!DOCTYPE html>
<%@ include file="header.jsp" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html lang="en">
<head>
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
    <meta charset="utf-8" />
    <title>User Profile Page - Profile</title>

    <meta name="description" content="3 styles with inline editable feature" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0" />

    <!-- bootstrap & fontawesome -->
    <link rel="stylesheet" href="assets/css/bootstrap.min.css" />
    <link rel="stylesheet" href="assets/font-awesome/4.5.0/css/font-awesome.min.css" />

    <!-- page specific plugin styles -->
    <link rel="stylesheet" href="assets/css/jquery-ui.custom.min.css" />
    <link rel="stylesheet" href="assets/css/jquery.gritter.min.css" />
    <link rel="stylesheet" href="assets/css/select2.min.css" />
    <link rel="stylesheet" href="assets/css/bootstrap-datepicker3.min.css" />
    <link rel="stylesheet" href="assets/css/bootstrap-editable.min.css" />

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

    <!-- ace settings handler -->
    <script src="assets/js/ace-extra.min.js"></script>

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

    <%@ include file="navBar.jsp" %>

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
                              <li class="active">PROFILE</li>
                </ul><!-- /.breadcrumb -->

            <div class="page-content">

                <div class="row">
                    <div class="col-xs-12">
                        <!-- PAGE CONTENT BEGINS -->

                        <div class="hr dotted"></div>
                            <div id="user-profile-2" class="user-profile">
                                <div class="tabbable">
                                    <ul class="nav nav-tabs padding-18">
                                        <li class="active">
                                            <a data-toggle="tab" href="#home">
                                                <i class="green ace-icon fa fa-user bigger-120"></i>
                                                ADMIN DETAILS
                                            </a>
                                        </li>

                                        <li>
                                            <a data-toggle="tab" href="#feed">
                                                <i class="orange ace-icon fa fa-rss bigger-120"></i>
                                                PENSIONER DETAILS
                                            </a>
                                        </li>
                                        <li>
                                            <a data-toggle="tab" href="#friends">
                                                <i class="pink ace-icon fa fa-picture-o bigger-120"></i>
                                                DEDUCTION
                                            </a>
                                        </li>
                                        <li>
                                            <a data-toggle="tab" href="#feed1">
                                                <i class="pink ace-icon fa fa-picture-o bigger-120"></i>
                                                FAMILY DETAILS
                                            </a>
                                        </li>
                                    </ul>

                                    <div class="tab-content no-border padding-24">
                                        <div id="home" class="tab-pane in active">
                                            <div class="row">
                                                <div class="col-xs-12 col-sm-3 center">
															<span class="profile-picture">
																<img class="editable img-responsive" alt="Alex's Avatar" id="avatar2" src="assets/images/avatars/profile-pic.jpg" />
															</span>

                                                    <div class="space space-4"></div>

                                                </div><!-- /.col -->

                                                <div class="col-xs-12 col-sm-9">
                                                    <h4 class="blue">
                                                        <span class="middle">${personal.getEmployeeId()}</span>

                                                        <span class="label label-purple arrowed-in-right">
																	<i class="ace-icon fa fa-circle smaller-80 align-middle"></i>
																	online
																</span>
                                                    </h4>

                                                    <div class="profile-user-info d-flex flex-wrap gap-4 p-3 border rounded" style="background-color: #f9f9f9;">

                                                        <div class="d-flex align-items-center me-4">
                                                            <strong class="me-2">Employee ID:</strong>
                                                            <span>${personal.getEmployeeId()}</span>
                                                        </div>

                                                        <div class="d-flex align-items-center me-4">
                                                            <strong class="me-2">Employee Name:</strong>
                                                            <span class="me-1"></span>
                                                            <span>${personal.getEmpName()}</span>
                                                        </div>

                                                        <div class="d-flex align-items-center me-4">
                                                            <strong class="me-2">Gender:</strong>
                                                            <span>${personal.getGender()}</span>
                                                        </div>

                                                        <div class="d-flex align-items-center me-4">
                                                            <strong class="me-2">Date of Birth:</strong>
                                                            <span>${personal.getDob()}</span>
                                                        </div>

                                                        <div class="d-flex align-items-center me-4">
                                                            <strong class="me-2">Address:</strong>
                                                            <span>${personal.getLocality()}</span>
                                                        </div>

<%--                                                        <div class="d-flex align-items-center me-4">--%>
<%--                                                            <strong class="me-2">Date of Retirement:</strong>--%>
<%--                                                            <span>3 hours ago</span>--%>
<%--                                                        </div>--%>

                                                    </div>


                                                    <div class="hr hr-8 dotted"></div>
                                                </div><!-- /.col -->
                                            </div><!-- /.row -->

                                            <div class="space-20"></div>



                                        </div><!-- /#home -->

                                        <div id="feed" class="tab-pane">
                                            <div class="space-12"></div>
                                                <div class="card shadow rounded">
                                                    <div class="card-header text-center text-white text-uppercase fw-bold " style=" color: #FFFFFF;background: #7DB4D8; padding: 10px; font-size: 15px;">
                                                        <u>Personal Details</u>
                                                    </div>
                                                </div>
                                                <div class="card-body">
                                                    <div class="row mb-3">
                                                        <div class="col-md-6">
                                                            <div class="space"></div>
                                                            <div class="col-md-4">
                                                                <label class="form-label">Type of Retirement</label>
                                                            </div>
                                                            <div class="col-md-8">
                                                                <input type="text" class="form-control" value= ${personal.getPenType()} readonly/>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-6">
                                                            <div class="space"></div>
                                                            <div class="col-md-4"><label  class="form-label me-2 mb-0" style="min-width: 120px;">Employee ID</label></div>
                                                            <div class="col-md-8">
                                                                <input type="text" class="form-control" value= ${personal.getEmployeeId()} readonly/>
                                                            </div>
                                                         </div>
                                                    </div>
                                                    <div class="row mb-3">
                                                        <div class="col-md-6">
                                                            <div class="space"></div>
                                                                <div class="col-md-4"><label>Employee Name</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getEmpName()} readonly/>
                                                                </div>
                                                        </div>
                                                      <div class="col-md-6">
                                                        <div class="space"></div>
                                                        <div class="col-md-4"><label>Marital Status</label></div>
                                                        <div class="col-md-8">
                                                            <input type="text" class="form-control" value= ${personal.getMaritalStatus()} readonly/>
                                                        </div>
                                                      </div>
                                                    </div>
                                                  <div class="row mb-3">
                                                    <div class="col-md-6">
                                                        <div class="space"></div>
                                                        <div class="col-md-4"><label>Gender</label></div>
                                                        <div class="col-md-8">
                                                            <input type="text" class="form-control" value= ${personal.getGender()} readonly/>
                                                        </div>
                                                    </div>

                                                    <div class="col-md-6">
                                                        <div class="space"></div>
                                                        <div class="col-md-4"><label >Date of Birth</label></div>
                                                        <div class="col-md-8">
                                                            <input type="text" class="form-control" value= ${personal.getDob()} readonly/>
                                                        </div>
                                                    </div>
                                                  </div>
                                                 <div class="row mb-3">
                                                     <div class="col-md-6">
                                                         <div class="space"></div>
                                                         <div class="col-md-4"><label >Date of Joining</label></div>
                                                         <div class="col-md-8">
                                                             <input type="text" class="form-control" value= ${personal.getDoj()} readonly/>
                                                         </div>
                                                     </div>
                                                     <div class="col-md-6">
                                                         <div class="space"></div>
                                                         <div class="col-md-4"><label >Date of Retirement</label></div>
                                                         <div class="col-md-8">
                                                             <input type="text" class="form-control" value= ${personal.getDor()} readonly/>
                                                         </div>
                                                     </div>
                                                 </div>

                                                  <div class="row mb-3">
                                                    <div class="col-md-6">
                                                        <div class="space"></div>
                                                        <div class="col-md-4">
                                                            <label >Father/Husband Name</label>
                                                        </div>
                                                        <div class="col-md-8">
                                                            <input type="text" class="form-control" value= ${personal.getFatherName()} readonly/>
                                                        </div>
                                                    </div>

                                                    <div class="col-md-6">
                                                        <div class="space"></div>
                                                        <div class="col-md-4"><label>Spouse's Name</label></div>
                                                        <div class="col-md-8">
                                                            <input type="text" class="form-control" value= ${personal.getSpouseName()} readonly/>
                                                        </div>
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
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getPensionerName()} readonly/>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"> <label>Date Of Birth of Pensioner</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getDobP()} readonly/>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row mb-3">
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label>Gender </label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= male readonly/>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label>Id Mark </label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getIdMark()} readonly/>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row mb-3">
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"> <label>Height (in inches)</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getHeight()} readonly/>
                                                                </div>
                                                            </div>
<%--                                                            <div class="col-md-6">--%>
<%--                                                                <div class="space"></div>--%>
<%--                                                                <div class="col-md-4"> <label>House No/Locality </label></div>--%>
<%--                                                                <div class="col-md-8">--%>
<%--                                                                    <input type="text" class="form-control" value= ${personal.getHouseNo()} readonly/>--%>
<%--                                                                </div>--%>
<%--                                                            </div>--%>
                                                        </div>

                                                        <div class="row mb-3">
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"> <label>Street/District/PIN </label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getPin()} readonly/>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"> <label>State/Province</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getProvince()} readonly/>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row mb-3">
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label >Paper Sign Date</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getPsd()} readonly/>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label >Commencement Date*</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getPcd()} readonly/>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row mb-3">
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label>Eligible for Gratuity* </label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getGratuity()} readonly/>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label>Office Name</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getOfficeDetails()} readonly/>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="row mb-3">
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label>Last Designation</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getLastDesignation()} readonly/>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label>Department Name </label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getDepartmentName()} readonly/>
                                                                </div>
                                                            </div>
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
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label>NPA (in case of Doctors)</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getNpaOffice()} readonly/>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label>Basic Salary Category</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getBasicPay()} readonly/>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row mb-3">
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label>Pay Matrix *</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getPayMatrix()} readonly/>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label>Pay Matrix Level *</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getPayMatrixLevel()} readonly/>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row mb-3">
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label>D.A. (in %) *</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getDa()} readonly/>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <div class="space"></div>
                                                                <div class="col-md-4"><label>House No/Locality</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getLocality()} readonly/>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row mb-3">
                                                            <div class="col-md-6"><div class="space"></div>
                                                                <div class="col-md-4">  <label>Commutation (in %)  </label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getCommutation()} readonly/>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6"><div class="space"></div>
                                                                <div class="col-md-4"><label>Pay Commission</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getCommission()} readonly/>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row mb-3">
                                                            <div class="col-md-6"><div class="space"></div>
                                                                <div class="col-md-4"><label>Avg. Basic Pay (last 10 months with grade pay)</label></div>
                                                                <div class="col-md-8">
                                                                    <input type="text" class="form-control" value= ${personal.getBasicPay()} readonly/>
                                                                </div>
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
                                                                    <div class="col-md-8">
                                                                        <input type="text" class="form-control" value= ${personal.getTreasuryName()} readonly/>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-6"><div class="space"></div>
                                                                    <div class="col-md-4"><label>Bank Name</label></div>
                                                                    <div class="col-md-8">
                                                                        <input type="text" class="form-control" value= ${personal.getBankName()} readonly/>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="row mb-3">
                                                                <div class="col-md-6"><div class="space"></div>
                                                                    <div class="col-md-4"><label>Bank Code</label></div>
                                                                    <div class="col-md-8">
                                                                        <input type="text" class="form-control" value= ${personal.getBankCode()} readonly/>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-6"><div class="space"></div>
                                                                    <div class="col-md-4"><label>Bank IFSC Code</label></div>
                                                                    <div class="col-md-8">
                                                                        <input type="text" class="form-control" value= ${personal.getIfsc()} readonly/>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="row mb-3">
                                                                <div class="col-md-6"><div class="space"></div>
                                                                    <div class="col-md-4"> <label>Treasury Code</label></div>
                                                                    <div class="col-md-8">
                                                                        <input type="text" class="form-control" value= ${personal.getTreasuryCode()} readonly/>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-6"><div class="space"></div>
                                                                    <div class="col-md-4"><label>Bank Account No.</label></div>
                                                                    <div class="col-md-8">
                                                                        <input type="text" class="form-control" value= ${personal.getAccount()} readonly/>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="row mb-3">
                                                                <div class="col-md-6"><div class="space"></div>
                                                                    <div class="col-md-4"> <label>PAN No.</label></div>
                                                                    <div class="col-md-8">
                                                                        <input type="text" class="form-control" value= ${personal.getPanNo()} readonly/>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                  </div>
                                                  <div class="hr hr-double hr-dotted hr18"></div><!-- PAGE CONTENT ENDS -->
                                                  <div class="space"></div>
                                                </div>
                                        </div>
                                        <div id="friends" class="tab-pane">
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
                                                                <input type="text" class="form-control" value= ${deduction.getWithholdPension()} readonly/>
                                                            </div>
                                                        </div>

                                                        <div class="col-md-6">
                                                            <div class="space"></div>
                                                            <div class="col-md-4">
                                                                <label>Amount (%)</label>
                                                            </div>
                                                            <div class="col-md-8">
                                                                <input type="text" class="form-control" value= ${deduction.getAmountPercent()} readonly/>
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
                                                                <input type="text" class="form-control" value= ${deduction.getProvisionalPension()} readonly/>
                                                            </div>
                                                        </div>

                                                        <div class="col-md-6">
                                                            <div class="space"></div>
                                                            <div class="col-md-4">
                                                                <label>Provisional Pension &#8377;</label>
                                                            </div>
                                                            <div class="col-md-8">
                                                                <input type="text" class="form-control" value= ${deduction.getProvisionalPensionAmount()} readonly/>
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
                                                                <input type="text" class="form-control" value= ${deduction.getProvisionalGratuity()} readonly/>
                                                            </div>
                                                        </div>

                                                        <div class="col-md-6">
                                                            <div class="space"></div>
                                                            <div class="col-md-4">
                                                                <label>Provisional Gratuity &#8377;</label>
                                                            </div>
                                                            <div class="col-md-8">
                                                                <input type="text" class="form-control" value= ${deduction.getProvisionalGratuityAmount()} readonly/>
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
                                                                <input type="text" class="form-control" value= ${deduction.getStoppedGratuity()} readonly/>
                                                            </div>
                                                        </div>

                                                        <div class="col-md-6">
                                                            <div class="space"></div>
                                                            <div class="col-md-4">
                                                                <label>Stopped Gratuity &#8377;</label>
                                                            </div>
                                                            <div class="col-md-8">
                                                                <input type="text" class="form-control" value= ${deduction.getStoppedGratuityAmount()} readonly/>
                                                            </div>
                                                        </div>
                                                    </div>

                                                </div>
                                            </div>

                                            <div class="hr hr10 hr-double"></div>
                                        </div>

                                        <div id="feed1" class="tab-pane">
                                            <div class="card-body">
                                                <div id="family-details-container">
                                                    <div class="col-lg-12 row">
                                                        <c:forEach var="family" items="${families}" varStatus="status">
                                                            <div class="row mb-3 family-entry">
                                                                <!-- Serial Number -->
                                                                <div class="col-md-1">
                                                                    <div class="label-title">SN.</div>
                                                                    <input type="text" class="form-control sno-field" value="${status.index + 1}" readonly />
                                                                </div>

                                                                <!-- Guardian Name (From EmbeddedId) -->
                                                                <div class="col-md-2">
                                                                    <label>Guardian Name</label>
                                                                    <input type="text" class="form-control" value="${family.id.guardianName}" readonly />
                                                                </div>

                                                                <!-- Guardian DOB -->
                                                                <div class="col-md-2">
                                                                    <label>DOB</label>
                                                                    <input type="text" class="form-control" value="${family.guardianDOB}" readonly />
                                                                </div>

                                                                <!-- Guardian Relation -->
                                                                <div class="col-md-2">
                                                                    <label>Relation</label>
                                                                    <input type="text" class="form-control" value="${family.guardianRelation}" readonly />
                                                                </div>

                                                                <!-- Guardian Locality -->
                                                                <div class="col-md-2">
                                                                    <label>Locality</label>
                                                                    <input type="text" class="form-control" value="${family.guardianLocality}" readonly />
                                                                </div>

                                                                <!-- Guardian PIN -->
                                                                <div class="col-md-1">
                                                                    <label>PIN</label>
                                                                    <input type="text" class="form-control" value="${family.guardianPIN}" readonly />
                                                                </div>

                                                                <!-- Guardian State -->
                                                                <div class="col-md-2">
                                                                    <label>State</label>
                                                                    <input type="text" class="form-control" value="${family.guardianState}" readonly />
                                                                </div>
                                                            </div>
                                                        </c:forEach>
                                                    </div>
                                                </div>
                                            </div>



                                            <div class="hr hr10 hr-double"></div>


                                        </div>

                                        <div id="pictures" class="tab-pane">
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>


                        <!-- PAGE CONTENT ENDS -->
                    </div><!-- /.col -->
                </div><!-- /.row -->
            </div><!-- /.page-content -->
        </div>
    </div><!-- /.main-content -->

    <div class="footer">
        <div class="footer-inner">
            <div class="footer-content">
						<span class="bigger-120">
							<span class="blue bolder">Government</span>
							e-Portal &copy; 2013-2025
						</span>

                &nbsp; &nbsp;
                <span class="action-buttons">
							<a href="#">
								<i class="ace-icon fa fa-twitter-square light-blue bigger-150"></i>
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
<script src="assets/js/jquery.ui.touch-punch.min.js"></script>
<script src="assets/js/jquery.gritter.min.js"></script>
<script src="assets/js/bootbox.js"></script>
<script src="assets/js/jquery.easypiechart.min.js"></script>
<script src="assets/js/bootstrap-datepicker.min.js"></script>
<script src="assets/js/jquery.hotkeys.index.min.js"></script>
<script src="assets/js/bootstrap-wysiwyg.min.js"></script>
<script src="assets/js/select2.min.js"></script>
<script src="assets/js/spinbox.min.js"></script>
<script src="assets/js/bootstrap-editable.min.js"></script>
<script src="assets/js/ace-editable.min.js"></script>
<script src="assets/js/jquery.maskedinput.min.js"></script>

<!-- ace scripts -->
<script src="assets/js/ace-elements.min.js"></script>
<script src="assets/js/ace.min.js"></script>

<!-- inline scripts related to this page -->
<script type="text/javascript">
    jQuery(function($) {

        //editables on first profile page
        $.fn.editable.defaults.mode = 'inline';
        $.fn.editableform.loading = "<div class='editableform-loading'><i class='ace-icon fa fa-spinner fa-spin fa-2x light-blue'></i></div>";
        $.fn.editableform.buttons = '<button type="submit" class="btn btn-info editable-submit"><i class="ace-icon fa fa-check"></i></button>'+
            '<button type="button" class="btn editable-cancel"><i class="ace-icon fa fa-times"></i></button>';

        //editables

        //text editable
        $('#username')
            .editable({
                type: 'text',
                name: 'username'
            });



        //select2 editable
        var countries = [];
        $.each({ "CA": "Canada", "IN": "India", "NL": "Netherlands", "TR": "Turkey", "US": "United States"}, function(k, v) {
            countries.push({id: k, text: v});
        });

        var cities = [];
        cities["CA"] = [];
        $.each(["Toronto", "Ottawa", "Calgary", "Vancouver"] , function(k, v){
            cities["CA"].push({id: v, text: v});
        });
        cities["IN"] = [];
        $.each(["Delhi", "Mumbai", "Bangalore"] , function(k, v){
            cities["IN"].push({id: v, text: v});
        });
        cities["NL"] = [];
        $.each(["Amsterdam", "Rotterdam", "The Hague"] , function(k, v){
            cities["NL"].push({id: v, text: v});
        });
        cities["TR"] = [];
        $.each(["Ankara", "Istanbul", "Izmir"] , function(k, v){
            cities["TR"].push({id: v, text: v});
        });
        cities["US"] = [];
        $.each(["New York", "Miami", "Los Angeles", "Chicago", "Wysconsin"] , function(k, v){
            cities["US"].push({id: v, text: v});
        });

        var currentValue = "NL";
        $('#country').editable({
            type: 'select2',
            value : 'NL',
            //onblur:'ignore',
            source: countries,
            select2: {
                'width': 140
            },
            success: function(response, newValue) {
                if(currentValue == newValue) return;
                currentValue = newValue;

                var new_source = (!newValue || newValue == "") ? [] : cities[newValue];

                //the destroy method is causing errors in x-editable v1.4.6+
                //it worked fine in v1.4.5
                /**
                 $('#city').editable('destroy').editable({
							type: 'select2',
							source: new_source
						}).editable('setValue', null);
                 */

                    //so we remove it altogether and create a new element
                var city = $('#city').removeAttr('id').get(0);
                $(city).clone().attr('id', 'city').text('Select City').editable({
                    type: 'select2',
                    value : null,
                    //onblur:'ignore',
                    source: new_source,
                    select2: {
                        'width': 140
                    }
                }).insertAfter(city);//insert it after previous instance
                $(city).remove();//remove previous instance

            }
        });

        $('#city').editable({
            type: 'select2',
            value : 'Amsterdam',
            //onblur:'ignore',
            source: cities[currentValue],
            select2: {
                'width': 140
            }
        });



        //custom date editable
        $('#signup').editable({
            type: 'adate',
            date: {
                //datepicker plugin options
                format: 'yyyy/mm/dd',
                viewformat: 'yyyy/mm/dd',
                weekStart: 1

                //,nativeUI: true//if true and browser support input[type=date], native browser control will be used
                //,format: 'yyyy-mm-dd',
                //viewformat: 'yyyy-mm-dd'
            }
        })

        $('#age').editable({
            type: 'spinner',
            name : 'age',
            spinner : {
                min : 16,
                max : 99,
                step: 1,
                on_sides: true
                //,nativeUI: true//if true and browser support input[type=number], native browser control will be used
            }
        });


        $('#login').editable({
            type: 'slider',
            name : 'login',

            slider : {
                min : 1,
                max: 50,
                width: 100
                //,nativeUI: true//if true and browser support input[type=range], native browser control will be used
            },
            success: function(response, newValue) {
                if(parseInt(newValue) == 1)
                    $(this).html(newValue + " hour ago");
                else $(this).html(newValue + " hours ago");
            }
        });

        $('#about').editable({
            mode: 'inline',
            type: 'wysiwyg',
            name : 'about',

            wysiwyg : {
                //css : {'max-width':'300px'}
            },
            success: function(response, newValue) {
            }
        });



        // *** editable avatar *** //
        try {//ie8 throws some harmless exceptions, so let's catch'em

            //first let's add a fake appendChild method for Image element for browsers that have a problem with this
            //because editable plugin calls appendChild, and it causes errors on IE at unpredicted points
            try {
                document.createElement('IMG').appendChild(document.createElement('B'));
            } catch(e) {
                Image.prototype.appendChild = function(el){}
            }

            var last_gritter
            $('#avatar').editable({
                type: 'image',
                name: 'avatar',
                value: null,
                //onblur: 'ignore',  //don't reset or hide editable onblur?!
                image: {
                    //specify ace file input plugin's options here
                    btn_choose: 'Change Avatar',
                    droppable: true,
                    maxSize: 110000,//~100Kb

                    //and a few extra ones here
                    name: 'avatar',//put the field name here as well, will be used inside the custom plugin
                    on_error : function(error_type) {//on_error function will be called when the selected file has a problem
                        if(last_gritter) $.gritter.remove(last_gritter);
                        if(error_type == 1) {//file format error
                            last_gritter = $.gritter.add({
                                title: 'File is not an image!',
                                text: 'Please choose a jpg|gif|png image!',
                                class_name: 'gritter-error gritter-center'
                            });
                        } else if(error_type == 2) {//file size rror
                            last_gritter = $.gritter.add({
                                title: 'File too big!',
                                text: 'Image size should not exceed 100Kb!',
                                class_name: 'gritter-error gritter-center'
                            });
                        }
                        else {//other error
                        }
                    },
                    on_success : function() {
                        $.gritter.removeAll();
                    }
                },
                url: function(params) {
                    // ***UPDATE AVATAR HERE*** //
                    //for a working upload example you can replace the contents of this function with
                    //examples/profile-avatar-update.js

                    var deferred = new $.Deferred

                    var value = $('#avatar').next().find('input[type=hidden]:eq(0)').val();
                    if(!value || value.length == 0) {
                        deferred.resolve();
                        return deferred.promise();
                    }


                    //dummy upload
                    setTimeout(function(){
                        if("FileReader" in window) {
                            //for browsers that have a thumbnail of selected image
                            var thumb = $('#avatar').next().find('img').data('thumb');
                            if(thumb) $('#avatar').get(0).src = thumb;
                        }

                        deferred.resolve({'status':'OK'});

                        if(last_gritter) $.gritter.remove(last_gritter);
                        last_gritter = $.gritter.add({
                            title: 'Avatar Updated!',
                            text: 'Uploading to server can be easily implemented. A working example is included with the template.',
                            class_name: 'gritter-info gritter-center'
                        });

                    } , parseInt(Math.random() * 800 + 800))

                    return deferred.promise();

                    // ***END OF UPDATE AVATAR HERE*** //
                },

                success: function(response, newValue) {
                }
            })
        }catch(e) {}

        /**
         //let's display edit mode by default?
         var blank_image = true;//somehow you determine if image is initially blank or not, or you just want to display file input at first
         if(blank_image) {
					$('#avatar').editable('show').on('hidden', function(e, reason) {
						if(reason == 'onblur') {
							$('#avatar').editable('show');
							return;
						}
						$('#avatar').off('hidden');
					})
				}
         */

        //another option is using modals
        $('#avatar2').on('click', function(){
            var modal =
                '<div class="modal fade">\
                  <div class="modal-dialog">\
                   <div class="modal-content">\
                    <div class="modal-header">\
                        <button type="button" class="close" data-dismiss="modal">&times;</button>\
                        <h4 class="blue">Change Avatar</h4>\
                    </div>\
                    \
                    <form class="no-margin">\
                     <div class="modal-body">\
                        <div class="space-4"></div>\
                        <div style="width:75%;margin-left:12%;"><input type="file" name="file-input" /></div>\
                     </div>\
                    \
                     <div class="modal-footer center">\
                        <button type="submit" class="btn btn-sm btn-success"><i class="ace-icon fa fa-check"></i> Submit</button>\
                        <button type="button" class="btn btn-sm" data-dismiss="modal"><i class="ace-icon fa fa-times"></i> Cancel</button>\
                     </div>\
                    </form>\
                  </div>\
                 </div>\
                </div>';


            var modal = $(modal);
            modal.modal("show").on("hidden", function(){
                modal.remove();
            });

            var working = false;

            var form = modal.find('form:eq(0)');
            var file = form.find('input[type=file]').eq(0);
            file.ace_file_input({
                style:'well',
                btn_choose:'Click to choose new avatar',
                btn_change:null,
                no_icon:'ace-icon fa fa-picture-o',
                thumbnail:'small',
                before_remove: function() {
                    //don't remove/reset files while being uploaded
                    return !working;
                },
                allowExt: ['jpg', 'jpeg', 'png', 'gif'],
                allowMime: ['image/jpg', 'image/jpeg', 'image/png', 'image/gif']
            });

            form.on('submit', function(){
                if(!file.data('ace_input_files')) return false;

                file.ace_file_input('disable');
                form.find('button').attr('disabled', 'disabled');
                form.find('.modal-body').append("<div class='center'><i class='ace-icon fa fa-spinner fa-spin bigger-150 orange'></i></div>");

                var deferred = new $.Deferred;
                working = true;
                deferred.done(function() {
                    form.find('button').removeAttr('disabled');
                    form.find('input[type=file]').ace_file_input('enable');
                    form.find('.modal-body > :last-child').remove();

                    modal.modal("hide");

                    var thumb = file.next().find('img').data('thumb');
                    if(thumb) $('#avatar2').get(0).src = thumb;

                    working = false;
                });


                setTimeout(function(){
                    deferred.resolve();
                } , parseInt(Math.random() * 800 + 800));

                return false;
            });

        });



        //////////////////////////////
        $('#profile-feed-1').ace_scroll({
            height: '250px',
            mouseWheelLock: true,
            alwaysVisible : true
        });

        $('a[ data-original-title]').tooltip();

        $('.easy-pie-chart.percentage').each(function(){
            var barColor = $(this).data('color') || '#555';
            var trackColor = '#E2E2E2';
            var size = parseInt($(this).data('size')) || 72;
            $(this).easyPieChart({
                barColor: barColor,
                trackColor: trackColor,
                scaleColor: false,
                lineCap: 'butt',
                lineWidth: parseInt(size/10),
                animate:false,
                size: size
            }).css('color', barColor);
        });

        ///////////////////////////////////////////

        //right & left position
        //show the user info on right or left depending on its position
        $('#user-profile-2 .memberdiv').on('mouseenter touchstart', function(){
            var $this = $(this);
            var $parent = $this.closest('.tab-pane');

            var off1 = $parent.offset();
            var w1 = $parent.width();

            var off2 = $this.offset();
            var w2 = $this.width();

            var place = 'left';
            if( parseInt(off2.left) < parseInt(off1.left) + parseInt(w1 / 2) ) place = 'right';

            $this.find('.popover').removeClass('right left').addClass(place);
        }).on('click', function(e) {
            e.preventDefault();
        });


        ///////////////////////////////////////////
        $('#user-profile-3')
            .find('input[type=file]').ace_file_input({
            style:'well',
            btn_choose:'Change avatar',
            btn_change:null,
            no_icon:'ace-icon fa fa-picture-o',
            thumbnail:'large',
            droppable:true,

            allowExt: ['jpg', 'jpeg', 'png', 'gif'],
            allowMime: ['image/jpg', 'image/jpeg', 'image/png', 'image/gif']
        })
            .end().find('button[type=reset]').on(ace.click_event, function(){
            $('#user-profile-3 input[type=file]').ace_file_input('reset_input');
        })
            .end().find('.date-picker').datepicker().next().on(ace.click_event, function(){
            $(this).prev().focus();
        })
        $('.input-mask-phone').mask('(999) 999-9999');

        $('#user-profile-3').find('input[type=file]').ace_file_input('show_file_list', [{type: 'image', name: $('#avatar').attr('src')}]);


        ////////////////////
        //change profile
        $('[data-toggle="buttons"] .btn').on('click', function(e){
            var target = $(this).find('input[type=radio]');
            var which = parseInt(target.val());
            $('.user-profile').parent().addClass('hide');
            $('#user-profile-'+which).parent().removeClass('hide');
        });



        /////////////////////////////////////
        $(document).one('ajaxloadstart.page', function(e) {
            //in ajax mode, remove remaining elements before leaving page
            try {
                $('.editable').editable('destroy');
            } catch(e) {}
            $('[class*=select2]').remove();
        });
    });
</script>
</body>
</html>
