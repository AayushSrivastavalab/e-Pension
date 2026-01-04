package com.pension.controller;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.pension.dto.FamilyDtoWrappper;
import com.pension.entity.Deduction;
import com.pension.entity.Family;
import com.pension.entity.UserInfo;
import com.pension.repository.FamilyRepository;
import com.pension.service.DeductionService;
import com.pension.service.FamilyService;
import com.pension.service.UserInfoService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.text.ParseException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@RestController
public class UserController {

    @Autowired
    private UserInfoService userInfoService;

    @Autowired
    private DeductionService deductionService;

    @Autowired
    private FamilyService familyService;

    @Autowired
    ObjectMapper objectMapper;

    @PostMapping("/saveUserInfo")
    public ResponseEntity<?> saveUser(@Valid @RequestBody UserInfo user, BindingResult result) throws ParseException {
        System.out.println("data from input : " + user);
        if (result.hasErrors()) {
            System.out.println(result.toString());
            return ResponseEntity.badRequest().body(result.getAllErrors().get(0).getDefaultMessage());
        }

        userInfoService.saveUserInfo(user);
        return ResponseEntity.ok("User info saved successfully");
    }

    @PostMapping("/saveDeduction")
    public void saveDeduction(@RequestBody Deduction deduction) {
        System.out.println("Saving deduction info: " + deduction.toString());
        deductionService.saveDeduction(deduction);
    }

    @Autowired
    private FamilyRepository familyRepository;

    @PostMapping("/saveFamily")
    public ResponseEntity<String> saveFamily(@RequestBody FamilyDtoWrappper familyDtoWrappper) {
        System.out.println("Received family data: " + familyDtoWrappper);
        familyService.saveFamilyMembers(familyDtoWrappper);
        return ResponseEntity.ok("Family data inserted using native query.");
    }


//    @PostMapping("/getPersonalExitingDetails")
//    public String getPersonalDetails(@RequestParam String empId) throws JsonProcessingException {
//        System.out.println("employee id form UI : "+empId);
//String str = objectMapper.writeValueAsString(userInfoService.getPersonalDetail(empId));
////        model.addAttribute("personal",userInfoService.getPersonalDetail(empId));
////        model.addAttribute("deduction",userInfoService.getDeducationDetail(empId));
////        List<Family> families= userInfoService.getfamilyDetails(empId);
////
////        model.addAttribute("families",userInfoService.getfamilyDetails(empId));
//
//        return str ;
//    }


    @PostMapping("/getPersonalExitingDetails")
    public Map<String, Object> getPersonalExitingDetails(@RequestParam("empId") String empId) {
        Map<String, Object> response = new HashMap<>();

        response.put("personal", userInfoService.getPersonalDetail(empId));
        response.put("deduction", userInfoService.getDeducationDetail(empId));
        response.put("families", userInfoService.getfamilyDetails(empId));

        return response;
    }
}
