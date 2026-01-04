<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact Us - UP e-Pension Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
        }
        .contact-container {
            margin: 50px auto;
            max-width: 700px;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
        }
        h2 {
            margin-bottom: 20px;
        }
        textarea {
            resize: none;
        }
    </style>
</head>
<body>

<div class="container contact-container">
    <h2 class="text-center text-primary">Contact Us</h2>
    <p class="text-center">If you have any questions, feel free to reach out using the form below.</p>

    <form action="contact" method="post">
        <div class="mb-3">
            <label for="name" class="form-label"><b>Name</b></label>
            <input type="text" class="form-control" id="name" name="name" placeholder="Your full name" required>
        </div>

        <div class="mb-3">
            <label for="email" class="form-label"><b>Email</b></label>
            <input type="email" class="form-control" id="email" name="email" placeholder="example@mail.com" required>
        </div>

        <div class="mb-3">
            <label for="subject" class="form-label"><b>Subject</b></label>
            <input type="text" class="form-control" id="subject" name="subject" placeholder="Subject of your message" required>
        </div>

        <div class="mb-3">
            <label for="message" class="form-label"><b>Message</b></label>
            <textarea class="form-control" id="message" name="message" rows="4" placeholder="Write your message here..." required></textarea>
        </div>

        <button type="submit" class="btn btn-primary w-100">Send Message</button>
    </form>
</div>

</body>
</html>
