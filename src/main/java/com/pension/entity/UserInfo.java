package com.pension.entity;



import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;

import java.util.Date;


@Entity
@Table(name = "PERSONAL_DETAILS", schema = "DEMO")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class UserInfo {

    @Id
    @NotBlank(message = "employeeId")
    @Column(name = "EMPLOYEE_ID")
    private String employeeId;

    @NotBlank(message = "penType")
    @Column(name = "TYPEOFRETIREMENT")
    private String penType;

    @NotBlank(message = "empName")
    @Column(name = "NAME")
    private String empName;

    @NotBlank(message = "maritalStatus")
    @Column(name = "MARITAL_STATUS")
    private String maritalStatus;

    @NotBlank(message = "gender")
    @Column(name = "GENDER")
    private String gender;

    @Column(name = "DOB")
    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "dd/MM/yyyy")
    @DateTimeFormat(pattern = "dd/MM/yyyy")
    private String dob;


    @Column(name = "DOJ")
    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "dd/MM/yyyy")
    @DateTimeFormat(pattern = "dd/MM/yyyy")
    private String doj;

    @Column(name = "DOR")
    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "dd/MM/yyyy")
    @DateTimeFormat(pattern = "dd/MM/yyyy")
    private String dor;

    @NotBlank(message = "fatherName")
    @Column(name = "FATHER_NAME")
    private String fatherName;

    @Column(name = "SPOUSE_NAME")
    private String spouseName;

    @NotBlank(message = "pensionerName")
    @Column(name = "PENSIONERNAME")
    private String pensionerName;

    @NotNull(message = "dobP")
    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "dd/MM/yyyy")
    @DateTimeFormat(pattern = "dd/MM/yyyy")
    @Column(name = "DOB_P")
    private String dobP;

    @NotBlank(message = "genderP")
    @Column(name = "GENDER_P")
    private String genderP;

    @NotBlank(message = "idMark")
    @Size(max = 100, message = "idMark")
    @Pattern(regexp = "^[a-zA-Z0-9 .,-]*$", message = "idMark")
    @Column(name = "ID_MARK")
    private String idMark;

    @NotBlank(message = "height")
    @Column(name = "HEIGHT")
    private String height;

    @NotBlank(message = "locality")
    @Column(name = "LOCALITY")
    private String locality;

    @NotBlank(message = "pin")
    @Pattern(regexp = "^[0-9]{5,10}$", message = "pin")
    @Column(name = "PIN")
    private String pin;

    @NotBlank(message = "province")
    @Column(name = "PROVINCE")
    private String province;

    @NotNull(message = "psd")
    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "dd/MM/yyyy")
    @DateTimeFormat(pattern = "dd/MM/yyyy")
    @Column(name = "PAPERSIGN")
    private String psd;

    @NotNull(message = "pcd")
    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "dd/MM/yyyy")
    @DateTimeFormat(pattern = "dd/MM/yyyy")
    @Column(name = "COMMENCEMENTDATE")
    private String pcd;

    @NotBlank(message = "gratuity")
    @Column(name = "GRATUITY")
    private String gratuity;

    @NotBlank(message = "officeDetails")
    @Column(name = "OFFICEDETAILS")
    private String officeDetails;

    @NotBlank(message = "lastDesignation")
    @Column(name = "DESIGNATION")
    private String lastDesignation;

    @NotBlank(message = "departmentName")
    @Column(name = "DEPARTMENTNAME")
    private String departmentName;

    @NotBlank(message = "lastofficeaddress")
    @Column(name = "LASTOFFICEADDRESS")
    private String lastofficeaddress;

//    @NotBlank(message = "category")
    @Column(name = "CATEGORY")
    private String category;

    @NotBlank(message = "payMatrix")
    @Column(name = "MATRIX")
    private String payMatrix;

    @NotBlank(message = "payMatrixLevel")
    @Column(name = "PAY")
    private String payMatrixLevel;

    @NotBlank(message = "da")
    @Pattern(regexp = "^[0-9]+(\\.[0-9]{1,2})?$", message = "da")
    @Column(name = "DA")
    private String da;

//    @NotBlank(message = "houseNo")
//    @Column(name = "HOUSENO")
//    private String houseNo;

    @NotBlank(message = "commutation")
    @Pattern(regexp = "^[0-9]+(\\.[0-9]{1,2})?$", message = "commutation")
    @Column(name = "COMMUTATION")
    private String commutation;

//    @Pattern(regexp = "^$|^[0-9]+(\\.[0-9]{1,2})?$", message = "commission")
    @Column(name = "COMMISSION")
    private String commission;

    @NotBlank(message = "basicPay")
    @Pattern(regexp = "^[0-9]+(\\.[0-9]{1,2})?$", message = "basicPay")
    @Column(name = "BASIC")
    private String basicPay;

    @NotBlank(message = "npaOffice")
    @Column(name = "NPA")
    private String npaOffice;

    @NotNull(message = "treasuryName")
    @Column(name = "TREASURY")
    private String treasuryName;

    @NotBlank(message = "bankName")
    @Column(name = "BANKNAME")
    private String bankName;

    @NotBlank(message = "bankCode")
    @Column(name = "BANKCODE")
    private String bankCode;

    @NotBlank(message = "ifsc")
    @Pattern(regexp = "^[A-Za-z]{4}[0-9]{7}$", message = "ifsc")
    @Column(name = "IFSC")
    private String ifsc;

    @NotBlank(message = "treasuryCode")
    @Column(name = "TREASURYCODE")
    private String treasuryCode;


    @NotBlank(message = "account")
    @Pattern(regexp = "^[0-9]{9,18}$", message = "account")
    @Column(name = "ACCOUNT")
    private String account;

    @NotBlank(message = "panNo")
    @Pattern(regexp = "[A-Z]{5}[0-9]{4}[A-Z]{1}", message = "panNo")
    @Column(name = "PAN")
    private String panNo;
}