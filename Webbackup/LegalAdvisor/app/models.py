from django.contrib.auth.models import User
from django.db import models


class advocate(models.Model):
    name=models.CharField(max_length=100)
    email=models.CharField(max_length=100)
    phone=models.CharField(max_length=100)
    qualification=models.CharField(max_length=100)
    experience=models.CharField(max_length=100)
    status=models.CharField(max_length=100)
    gender=models.CharField(max_length=100)
    photo=models.TextField(max_length=100)
    proof=models.CharField(max_length=100)
    category =models.CharField(max_length=100)
    LOGIN=models.ForeignKey(User,on_delete=models.CASCADE)

class user(models.Model):
    name=models.CharField(max_length=100)
    email=models.CharField(max_length=100)
    phone=models.CharField(max_length=100)
    pin=models.CharField(max_length=100)
    post=models.CharField(max_length=100)
    place=models.CharField(max_length=100)
    LOGIN=models.ForeignKey(User,on_delete=models.CASCADE)


class cases(models.Model):
    case_type=models.CharField(max_length=100)
    description = models.CharField(max_length=100)
    date = models.CharField(max_length=100)
    status = models.CharField(max_length=100)
    USER=models.ForeignKey(user,on_delete=models.CASCADE)


class requests(models.Model):
    type=models.CharField(max_length=100)
    date=models.CharField(max_length=100)
    status=models.CharField(max_length=100)
    CASES= models.ForeignKey(cases, on_delete=models.CASCADE)
    ADVOCATE=models.ForeignKey(advocate, on_delete=models.CASCADE)




class daily_report(models.Model):
    report_date=models.CharField(max_length=100)
    summary=models.CharField(max_length=100)
    REQUEST = models.ForeignKey(requests,on_delete=models.CASCADE)


class complaints(models.Model):
    complaint=models.CharField(max_length=100)
    date=models.CharField(max_length=100)
    reply=models.CharField(max_length=100)
    reply_date=models.CharField(max_length=100)
    USER = models.ForeignKey(user,on_delete=models.CASCADE)

class hearing_date(models.Model):
    description=models.CharField(max_length=100)
    date=models.CharField(max_length=100)
    REQUEST = models.ForeignKey(requests,on_delete=models.CASCADE)
    status=models.CharField(max_length=100,default="pending")

    # ADVOCATE = models.ForeignKey(advocate,on_delete=models.CASCADE)
    # CASES = models.ForeignKey(cases,on_delete=models.CASCADE)

class feedback(models.Model):
    date=models.CharField(max_length=100)
    msg=models.CharField(max_length=100)
    rating=models.CharField(max_length=100)
    REQUEST = models.ForeignKey(requests,on_delete=models.CASCADE)


class chat(models.Model):
    date=models.CharField(max_length=100)
    msg=models.CharField(max_length=100)
    time=models.CharField(max_length=100)
    type=models.CharField(max_length=100, default="user")
    ADVOCATE = models.ForeignKey(advocate,on_delete=models.CASCADE)
    USER = models.ForeignKey(user,on_delete=models.CASCADE)

class chatbot(models.Model):
    date=models.CharField(max_length=100)
    msg=models.TextField(max_length=100)
    time=models.CharField(max_length=100)
    type=models.CharField(max_length=100, default="user")
    LOGIN=models.ForeignKey(User,on_delete=models.CASCADE)



