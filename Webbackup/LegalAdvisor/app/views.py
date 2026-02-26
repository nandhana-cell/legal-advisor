import datetime
import smtplib

from django.contrib.auth import authenticate, login
from django.contrib.auth.hashers import check_password, make_password
from django.contrib.auth.models import User, Group
from django.core.files.storage import FileSystemStorage
from django.http import JsonResponse, HttpResponse

from django.shortcuts import render

from app.models import advocate, user, cases, feedback, complaints, requests, daily_report, hearing_date, chat, chatbot

print(make_password("password"))

projectemail = "projectlegaladvisor@gmail.com"
apppassword = "ekgd mdgq bike whru"

# def loginn(request):
#    return render(request,'login.html')
#
# def admin_login(request)    :
#     username=request.POST['username']
#     password=request.POST['password']
#     data=authenticate(request,username=username,password=password)
#     if data is not None:
#         login(request,data)
#         if data.is_superuser:
#             return HttpResponse("<script>alert('admin home');window.location='/admin_home'</script>")
#     else:
#         return HttpResponse("iNVALID")
#
# def admin_home(request):
#     return render(request,'Admin/adminhome.html')
# def add_advocate(request):
#     return render(request,"Admin/addadvocate.html")
#
# # def add_adovacte_post(request):
# #     name=request.POST['name']
# #     email=request.POST['email']
# #     phone=request.POST['phone']
# #     qualification=request.POST['qualification']
# #     experience=request.POST['experience']
# #     status=request.POST['status']
# #
# #     obj=advocate()
# #     obj.name=name
# #     obj.email=email
# #     obj.phone=phone
# #     obj.qualification=qualification
# #     obj.experience=experience
# #     obj.status="pending"
# #     obj.save()
# #     return HttpResponse("<script>alert('admin home');window.location='/admin_home'<script>")
#
#
#
# def view_advocate(request):
#     data=advocate.objects.filter(status="pending")
#     return render(request,'Admin/advocateverify.html',{'data':data})
#
# def accept_advocate(request,id):
#     advocate.objects.filter(id=id).update(status="advocate")
#     return HttpResponse("accepted")
# def reject_advocate(request,id):
#     advocate.objects.filter(id=id).update(status="rejected")
#     return HttpResponse("rejected")
#
#
# def view_user(request):
#     data=user.objects.all()
#     return render(request,'admin/user1.html',{'data':data})
#
# def view_cases(request):
#     data=cases.objects.all()
#     return render(request,'admin/request.html',{'data':data})
#
# def view_feedback(request):
#     data=feedback.objects.all()
#     return render(request,'admin/feedback.html',{'data':data})
#
# def view_complaints(request):
#     data=complaints.objects.all()
#     return render(request,'admin/complaints.html',{'data':data})
#
# def send_reply(request,id):
#     return  render(request,'Admin/sendreply.html',{'id':id})
#
# def send_reply_post(request,id):
#     reply=request.POST['textfield']
#
#     complaints.objects.filter(id=id).update(reply=reply)
#     return HttpResponse("send reply")
#
# def change_password(request):
#    return render(request,'Admin/change password.html')
#
# def admin_change_password(request):
#     password=request.POST['textfield']
#     new_password=request.POST['textfield2']
#     confirm_password=request.POST['textfield3']
#     data=check_password(password,request.user.password)
#     if data:
#         if new_password == confirm_password:
#             user=request.user
#             user.set_password(new_password)
#             user.save()
#             return HttpResponse("password successfully changed")
#     else:
#         return HttpResponse("invalid username or password")
#
#
#
#
#
#



# ======================================admin====================================


def logins(request):    
    print("Login attempt")
    username = request.POST['username']
    password = request.POST['password']
    print(f"Username: {username}")
    
    data = authenticate(request, username=username, password=password)
    print(f"Authentication result: {data}")
    
    if data is not None:
        login(request, data)
        
        if data.is_superuser:
            return JsonResponse({
                'status': 'ok', 
                'type': 'admin', 
                'lid': request.user.id
            })
            
        elif data.groups.filter(name="advocate").exists():
            try:
                advocate_obj = advocate.objects.get(LOGIN=request.user.id, status="advocate")
                return JsonResponse({
                    'status': 'ok', 
                    'aid': advocate_obj.id,
                    'type': 'advocate',
                    'lid': advocate_obj.LOGIN_id
                })
            except advocate.DoesNotExist:
                return JsonResponse({'status': 'not verified'})
            except Exception as e:
                print(f"Advocate login error: {e}")
                return JsonResponse({'status': 'error', 'message': str(e)})
                
        elif data.groups.filter(name="user").exists():
            try:
                user_obj = user.objects.get(LOGIN=request.user.id)
                uid = user_obj.id
                
                # Send hearing date notifications
                hearing_count = _send_hearing_notifications(uid)
                
                return JsonResponse({
                    'status': 'ok', 
                    'uid': uid, 
                    'type': 'user',
                    'lid': user_obj.LOGIN_id,
                    "hearingcount": hearing_count
                })
                
            except user.DoesNotExist:
                return JsonResponse({'status': 'user not found'})
            except Exception as e:
                print(f"User login error: {e}")
                return JsonResponse({'status': 'error', 'message': str(e)})
                
    else:
        return JsonResponse({'status': 'invalid'})
    
def _send_hearing_notifications(uid):
    """Helper function to send hearing date notifications"""
    import datetime
    import smtplib
    from email.mime.text import MIMEText
    from email.mime.multipart import MIMEMultipart
    
    try:
        today = datetime.datetime.now().date()
        hearings = hearing_date.objects.filter(
            REQUEST__CASES__USER=uid, 
            status="pending"
        )
        
        print(f"Found {len(hearings)} pending hearings for user {uid}")
        
        sent_count = 0
        for hearing in hearings:
            try:
                # Parse the hearing date string to date object - handle different formats
                date_str = str(hearing.date).strip()
                print(f"Raw date string: '{date_str}'")
                
                # Try different date formats
                hearing_date_obj = None
                date_formats = [
                    "%Y-%m-%d %I:%M %p",  # 2024-01-15 11:31 AM
                    "%Y-%m-%d %H:%M",     # 2024-01-15 11:31
                    "%Y-%m-%d",           # 2024-01-15
                    "%d/%m/%Y %I:%M %p",  # 15/01/2024 11:31 AM
                    "%d/%m/%Y %H:%M",     # 15/01/2024 11:31
                    "%d/%m/%Y",           # 15/01/2024
                    "%m/%d/%Y %I:%M %p",  # 01/15/2024 11:31 AM
                    "%m/%d/%Y %H:%M",     # 01/15/2024 11:31
                    "%m/%d/%Y",           # 01/15/2024
                ]
                
                for date_format in date_formats:
                    try:
                        hearing_date_obj = datetime.datetime.strptime(date_str, date_format).date()
                        print(f"Successfully parsed with format: {date_format}")
                        break
                    except ValueError:
                        continue
                
                if hearing_date_obj is None:
                    print(f"Could not parse date: {date_str}")
                    continue
                
                print(f"Checking hearing {hearing.id}: {hearing_date_obj} vs today {today}")
                
                if hearing_date_obj != today:
                    print(f"Skipping hearing {hearing.id}, date {hearing_date_obj} does not match today {today}")
                    continue
                    
                # Send email notification
                sender_email = projectemail  # Make sure this is defined
                receiver_email = hearing.REQUEST.CASES.USER.email
                app_password = apppassword  # Make sure this is defined
                
                if not sender_email or not app_password:
                    print("Email credentials not configured")
                    continue
                
                if not receiver_email:
                    print(f"No email address found for user {hearing.REQUEST.CASES.USER}")
                    continue
                
                # Create email content
                case_description = hearing.REQUEST.CASES.description
                hearing_date_str = str(hearing.date)
                subject = "🔑 You have notification from legal advisor"
                
                html_content = f"""
                <html>
                  <body style="font-family: Arial, sans-serif; color: #333;">
                    <h2 style="color:#2c7be5;">🔑 Legal Advisor Website</h2>
                    <p>Hello,</p>
                    <p>Your next hearing date is scheduled for:</p>
                    <p style="padding:10px; background:#f4f4f4; 
                              border:1px solid #ddd; 
                              display:inline-block;
                              font-size:18px;
                              font-weight:bold;
                              color:#2c7be5;">
                      Case: {case_description}<br>
                      Date: {hearing_date_str}
                    </p>
                    <p>Please keep this information safe and do not share it with anyone.</p>
                    <hr>
                    <small style="color:gray;">This is an automated email from Legal Advisor System.</small>
                  </body>
                </html>
                """
                
                # Setup and send email
                server = smtplib.SMTP("smtp.gmail.com", 587)
                server.starttls()
                server.login(sender_email, app_password)
                
                msg = MIMEMultipart("alternative")
                msg["From"] = sender_email
                msg["To"] = receiver_email
                msg["Subject"] = subject
                msg.attach(MIMEText(html_content, "html"))
                
                server.send_message(msg)
                server.quit()
                
                # Update hearing status
                hearing.status = "sent"
                hearing.save()
                sent_count += 1
                
                print(f"✅ Email sent successfully to {receiver_email}")
                
            except smtplib.SMTPException as e:
                print(f"SMTP error sending email for hearing {hearing.id}: {e}")
            except Exception as e:
                print(f"Error processing hearing {hearing.id}: {e}")   #
        
        print(f"Total emails sent: {sent_count}")
        return sent_count
        
    except Exception as e:
        print(f"Error in hearing notifications: {e}")   #
        return 0 
def view_user(request):
    data=user.objects.all()
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "name":i.name,
            "email":i.email,
            "phone":i.phone,
            "pin":i.pin,
            "post":i.post,
            "place":i.place,
        })
        print(message)
    return  JsonResponse({'status':'ok','data':message})


def view_cases(request):
    data=cases.objects.filter()
    priorities = predict_case_priority(data)
    print(priorities,"PR")
    message=[]

    for case_id, prediction in priorities.items():
        print(f"Case {case_id}: {prediction['predicted_priority']} priority (Confidence: {prediction['confidence']:.2f})")
        i = cases.objects.get(id=case_id)
        message.append({
            "uid":i.USER.id,
            "name":i.USER.name,
            "email":i.USER.email,
            "phone":i.USER.phone,
            "pin":i.USER.pin,
            "post":i.USER.post,
            "place":i.USER.place,
            "id":i.id,
            "case_type":i.case_type,
            "description":i.description,
            "date":i.date,
            "casestatus":i.status,
            "status":f"{prediction['predicted_priority']} priority (Confidence: {prediction['confidence']:.2f})",
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})

def view_feedback(request):
    data=feedback.objects.all()
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "message":i.msg,
            "date":i.date,
            "user":i.REQUEST.CASES.USER.name,
        })
        print(message)

    return JsonResponse({'status': 'ok', 'data': message})


def view_complaints(request):
    data=complaints.objects.all()
    message=[]
    for i in data:
        message.append({
            "id": i.id,
            "complaint":i.complaint,
            "date":i.date,
            "reply":i.reply,
            "reply_date":i.reply_date,
            "user":i.USER.name,
            "email":i.USER.email,

        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})

def view_advocate(request):
    data = advocate.objects.filter(status='pending')
    message=[]
    for i in data:
        message.append({
             "id":i.id,
             "name":i.name,
             "email":i.email,
             "phone":i.phone,
             "qualification":i.qualification,
             "experience":i.experience,
             "status":i.status,
            "photo": i.photo,
            "gender": i.gender,
            "proof": i.proof,
            "category": i.category,
         })
    print(message)
    return JsonResponse({'status': 'ok', 'data': message})

def accept_advocate(request):
    aid=request.POST['aid']
    print(aid,"Aid")
    advocate.objects.filter(id=aid).update(status='advocate')
    return JsonResponse({'status': 'ok'})

def reject_advocate(request):
    aid = request.POST['aid']
    advocate.objects.filter(id=aid).update(status='reject')
    return JsonResponse({'status': 'ok'})
def view_accepted_advocate(request):

    data=advocate.objects.filter(status='advocate')
    message = []
    for i in data:
        message.append({
            "id": i.id,
            "name": i.name,
            "email": i.email,
            "phone": i.phone,
            "qualification": i.qualification,
            "experience": i.experience,
            "status": i.status,
            "photo":i.photo,
            "gender":i.gender,
            "proof":i.proof,
            "category":i.category,
        })
    print(message)
    malecount=advocate.objects.filter(status='advocate',gender="Male").count()
    femalecount=advocate.objects.filter(status='advocate',gender="Female").count()


    return JsonResponse({'status': 'ok', 'data': message,'malecount':malecount,'femalecount':femalecount})

def view_caserequest(request):
    data=requests.objects.all()
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "type":i.type,
            "date":i.date,
            "status":i.status,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})


def view_daily_report(request):
    data=daily_report.objects.all()
    message=[]
    for i in data:
        message.append({
            "id":i.id,

            "reportdate":i.report_date,
            "summary":i.summary,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})

def verifiedadvocate(request):
    data=advocate.objects.filter(status='advocate')
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "name": i.name,
            "email": i.email,
            "phone": i.phone,
            "qualification": i.qualification,
            "experience": i.experience,
            "photo":i.photo,
            "gender":i.gender,
            "proof":i.proof,

        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})


def sendreply(request):
    import datetime
    print("jii")
    reply = request.POST['reply']
    cid = request.POST['cid']
    complaints.objects.filter(id=cid).update(reply=reply,reply_date=datetime.datetime.now().date())
    return JsonResponse({'status': 'ok'})

def admin_change_password(request):
    current_password=request.POST['current_password']
    new_password=request.POST['new_password']
    confirm_password=request.POST['confirm_password']
    if current_password == current_password:
         if new_password == confirm_password:
             User.objects.filter(username = "admin").update(password=make_password(confirm_password))
             return JsonResponse({"status":"password successfully changed"})
    else:
        return JsonResponse({"status": "invalid username or password"})


#
# ===============================================ADVOCATE========================================================
def view_requestsendadvocate(request):
    aid=request.POST['aid']
    
    data=requests.objects.filter(ADVOCATE=aid)
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "type":i.type,
            "date":i.date,
            "status":i.status,
            "case_type":i.CASES.case_type,
            "description":i.CASES.description,
            "casedate":i.CASES.date,
            "casestatus":i.CASES.status,
            "name":i.CASES.USER.name,
            "email":i.CASES.USER.email,
            "phone":i.CASES.USER.phone,
            "uid":i.CASES.USER.id,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})


def accept_request(request):
    aid=request.POST['aid']
    print(aid,"Aid")
    requests.objects.filter(id=aid).update(status='accepted')
    cid = requests.objects.get(id=aid).CASES_id
    cases.objects.filter(id=cid).update(status='ongoing') 
    return JsonResponse({'status': 'ok'})

def reject_request(request):
    aid = request.POST['aid']
    requests.objects.filter(id=aid).update(status='reject')
    return JsonResponse({'status': 'ok'})

def accepted_request(request):
    aid=request.POST['aid']
    print(aid)
    data = requests.objects.filter(status='accepted', ADVOCATE_id=aid)
    message = []
    for i in data:
        message.append({
            "id": i.id,
            "type": i.type,
            "date": i.date,
            "status": i.status,
            "case_type": i.CASES.case_type,
            "description": i.CASES.description,
            "casedate": i.CASES.date,
            "casestatus": i.CASES.status,
            "name": i.CASES.USER.name,
            "email": i.CASES.USER.email,
            "phone": i.CASES.USER.phone,
            "uid": i.CASES.USER.id,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})

def adv_sendchat(request):
    adv_id=request.POST['adv_id']
    user_id=request.POST['user_id']
    msg=request.POST['message']

    from  datetime import datetime
    c=chat()
    c.ADVOCATE_id=adv_id
    c.USER_id=user_id
    c.msg=msg
    c.date=datetime.now().date()
    c.time=datetime.now().strftime("%H:%M")
    c.type="advocate"
    c.save()
    return JsonResponse({'status':"ok"})

def adv_viewchat(request):
    adv_id=request.POST['adv_id']
    user_id=request.POST['user_id']

    l=[]
    data=chat.objects.filter(ADVOCATE_id=adv_id, USER_id=user_id).order_by('id')
    print(data)
    for res in data:
        l.append({'id':res.id,'type':res.type,'date':res.date,'msg':res.msg,'time':res.time})
    return JsonResponse({'status':"ok",'data':l})



def add_daily_report(request):
    aid=request.POST['aid']
    CASE=request.POST['cid']
    print(CASE,"PO")

    summary=request.POST['summary']

    obj=daily_report()
    obj.summary=summary
    obj.report_date=datetime.now().date()
    obj.REQUEST_id  = CASE
    obj.save()
    return JsonResponse({'status': 'ok'})



def view_daily_reportadvocate(request):
    data=daily_report.objects.filter(REQUEST= request.POST['advcaseid'])
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "reportdate":i.report_date,
            "summary":i.summary,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})



def view_casessendadvocate(request):
    data=cases.objects.all()
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "case_type":i.case_type,
            "description":i.description,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})



def view_profileadvocate(request):
    aid=request.POST['aid']
    data=advocate.objects.filter(id=aid)
    message = []
    for i in data:
        message.append({
            "id": i.id,
            "name": i.name,
            "email": i.email,
            "phone": i.phone,
            "qualification": i.qualification,
            "experience": i.experience,
            "status": i.status,
            "photo":i.photo,
            "gender":i.gender,
            "proof":i.proof,
            "category": i.category,

        })
    print(message)
    return JsonResponse({'status': 'ok', 'data': message})


def register(request):

    name=request.POST['name']
    email=request.POST['email']
    phone = request.POST['phone']
    qualification = request.POST['qualification']
    experience = request.POST['experience']
    password = request.POST['password']
    confirm_password = request.POST['confirm_password']
    gender = request.POST['gender']
    fs = FileSystemStorage()
    image = request.FILES['image']
    image = fs.url(fs.save(image.name,image))
    proof = request.FILES['proof']
    proof = fs.url(fs.save(proof.name,proof))


    if User.objects.filter(username=email).exists():
        return JsonResponse({'message': 'email already exists'})

    if password == confirm_password:
        obj1=User()
        obj1.username=email
        obj1.password=make_password(password)
        obj1.save()
        obj1.groups.add(Group.objects.get(name='advocate'))


        obj=advocate()
        obj.name=name
        obj.email=email
        obj.phone=phone
        obj.gender=gender
        obj.photo=image
        obj.proof=proof
        obj.qualification=qualification
        obj.experience=experience
        obj.category= request.POST['category']
        obj.status='pending'
        obj.LOGIN=obj1
        obj.save()
        return JsonResponse({'status': 'ok'})
    return JsonResponse({'status': 'not found'})


def update(request):

    name=request.POST['name']
    email=request.POST['email']
    phone = request.POST['phone']
    qualification = request.POST['qualification']
    experience = request.POST['experience']
    gender = request.POST['gender']
    fs = FileSystemStorage()
    image = request.FILES['image']
    image = fs.url(fs.save(image.name,image))
    proof = request.FILES['proof']
    proof = fs.url(fs.save(proof.name,proof))

    obj=advocate.objects.get(id=request.POST['aid'])
    obj.name=name
    obj.email=email
    obj.phone=phone
    obj.gender=gender
    obj.photo=image
    obj.proof=proof
    obj.qualification=qualification
    obj.experience=experience
    obj.category= request.POST['category']
    obj.save()
    return JsonResponse({'status': 'ok'})


def view_hearing_dates(request):
    print(request.POST['advcaseid'],"PK")
    data=hearing_date.objects.filter(REQUEST=request.POST['advcaseid'])
    # aid=request.POST['aid']
    # data = hearing_date.objects.filter(aid)
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "date":i.date,
            "description":i.description
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})

def add_hearing_dates(request):

    CASE = request.POST['cid']
    description = request.POST['description']
    obj =   hearing_date()
    obj.description = description
    obj.date = request.POST['hearing_date']
    obj.REQUEST_id=CASE
    obj.save()
    return JsonResponse({'status': 'ok'})

def advocate_change_password(request):
    current_password=request.POST['current_password']
    new_password=request.POST['new_password']
    confirm_password=request.POST['confirm_password']
    if current_password == current_password:
         if new_password == confirm_password:
             User.objects.filter(username = "advocate").update(password=make_password(confirm_password))
             return JsonResponse({"status":"password successfully changed"})
    else:
        return JsonResponse({"status": "invalid username or password"})


# =====================================================================================================================

def uregister(request):

    name=request.POST['name']
    email=request.POST['email']
    phone = request.POST['phone']
    pin = request.POST['pin']
    post = request.POST['post']
    place = request.POST['place']
    password = request.POST['password']
    confirm_password = request.POST['confirm_password']
    if User.objects.filter(username=email).exists():
        return JsonResponse({'message': 'email already exists'})

    if password == confirm_password:
        obj1=User()
        obj1.username=email
        obj1.password=make_password(password)
        obj1.save()
        obj1.groups.add(Group.objects.get(name='user'))


        obj=user()
        obj.name=name
        obj.email=email
        obj.phone=phone
        obj.pin=pin
        obj.post=post
        obj.place=place
        obj.status='pending'
        obj.LOGIN=obj1
        obj.save()
        return JsonResponse({'status': 'ok'})
    return JsonResponse({'status': 'not found'})




def view_hearing_datesuser(request):
    data=hearing_date.objects.filter(REQUEST__CASES__USER=request.POST['uid']   )
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "date":i.date,
            "description":i.description,
                 "case_type":i.REQUEST.CASES.case_type,
            "case_description":i.REQUEST.CASES.description,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})




def view_profileuser(request):
    aid=request.POST['uid']
    data=user.objects.filter(id=aid)
    message = []
    for i in data:
        message.append({
            "id": i.id,
            "name": i.name,
            "email": i.email,
            "phone": i.phone,
            "pin": i.pin,
            "post": i.post,
            "place": i.place,


        })
    print(message)
    return JsonResponse({'status': 'ok', 'data': message})




def view_daily_reportuser(request):
    data=daily_report.objects.all()
    message=[]
    for i in data:
        message.append({
            "id":i.id,

            "reportdate":i.report_date,
            "summary":i.summary,
              "case_type":i.REQUEST.CASES.case_type,
            "case_description":i.REQUEST.CASES.description,

        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})


def view_reply(request):
    data=complaints.objects.filter(USER=request.POST['uid'])
    message=[]
    for i in data:
        message.append({
            "id": i.id,
            "complaint":i.complaint,
            "date":i.date,
            "reply":i.reply,
            "reply_date":i.reply_date,


        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})


def deletecases(request):
    cid=request.POST['id']
    cases.objects.filter(id=cid).delete()
    return JsonResponse({'status': 'ok'})



def user_change_password(request):
    lid =request.POST['lid']
    pwd=request.POST['pwd'] 
    current_password=request.POST['current_password']
    new_password=request.POST['new_password']
    confirm_password=request.POST['confirm_password']
    if current_password == pwd:
         if new_password == confirm_password:
             User.objects.filter(id=lid).update(password=make_password(confirm_password))
             return JsonResponse({"status":"ok"})
    else:
        return JsonResponse({"status": "invalid password"})


def view_advocateuser(request):
    if request.POST['casetype'] == "Others":
        data=advocate.objects.filter(status='advocate')
        message=[]
        for i in data:
            message.append({
                "id":i.id,
                "name": i.name,
                "email": i.email,
                "phone": i.phone,
                "qualification": i.qualification,
                "experience": i.experience,
                "photo": i.photo,
                "gender": i.gender,
                "proof": i.proof,

            })
            print(message)
        return JsonResponse({'status': 'ok', 'data': message})
    else:
        data = advocate.objects.filter(status='advocate',category=request.POST['casetype'])
        message = []
        for i in data:
            message.append({
                "id": i.id,
                "name": i.name,
                "email": i.email,
                "phone": i.phone,
                "qualification": i.qualification,
                "experience": i.experience,
                "photo": i.photo,
                "gender": i.gender,
                "proof": i.proof,

            })
            print(message)
        return JsonResponse({'status': 'ok', 'data': message})

def user_sendchat(request):
    adv_id=request.POST['adv_id']
    user_id=request.POST['user_id']
    msg=request.POST['message']
    print(adv_id)

    from  datetime import datetime
    c=chat()
    c.ADVOCATE_id=adv_id
    c.USER_id=user_id
    c.msg=msg
    c.date=datetime.now().date()
    c.time=datetime.now().strftime("%H:%M")
    c.type="user"
    c.save()
    return JsonResponse({'status':"ok"})

def user_viewchat(request):
    adv_id=request.POST['adv_id']
    user_id=request.POST['user_id']

    l=[]
    data=chat.objects.filter(ADVOCATE_id=adv_id, USER_id=user_id).order_by('id')
    print(data)
    for res in data:
        l.append({'id':res.id,'type':res.type,'date':res.date,'msg':res.msg,'time':res.time})
    return JsonResponse({'status':"ok",'data':l})


def add_chat(request):
    import datetime
    # from app.chatbotmain import get_response

    uid = request.POST['user_id']
    print(uid,"opo")
    message = request.POST['message']
    d=datetime.datetime.now().strftime("%Y-%m-%d")
    obj=chatbot()
    obj.date=d
    obj.type='user'
    obj.LOGIN_id=uid
    obj.msg=message
    obj.save()
    try:
        # resp = get_response(message)

        message = message

        import google.generativeai as genai


        # Configure with your API key
        genai.configure(api_key="AIzaSyAEOeJZVmvmE92Da8iTZsRU90Ps8AYstCM")  # Replace with your actual key

        for m in genai.list_models():
            print(m.name, "→", m.supported_generation_methods)

        # Initialize the model (using the correct flash model)
        model = genai.GenerativeModel('models/gemini-2.5-flash-lite')  # ✅ Current fastest model
        # Generate response with chatbot personality
        response = model.generate_content(
            f"""You are a friendly chat bot. Respond to the user's message with warmth and support.

            User: {message}

            Provide a conversational response that:
            - Shows empathy and understanding
            - Uses bullet points when helpful for clarity
            - Keeps responses under 3 sentences unless more detail is needed
            - Maintains a supportive, professional tone""",
            generation_config={
                "temperature": 0.7,
                "max_output_tokens": 1000
            }
        )
        print("\nGemini:", response.text, "\n")


        obj = chatbot()
        obj.date = d
        obj.type = 'chatbot'
        obj.LOGIN_id = uid
        obj.msg = response.text
        obj.save()
    except Exception as e:
        print(e,"error")
        obj = chatbot()
        obj.date = d
        obj.type = 'chatbot'
        obj.LOGIN_id = uid
        obj.msg = "Your Free Limit Expired"
        obj.save()

    return JsonResponse({'status':"Inserted"})



def view_chat(request):
    uid = request.POST['user_id']
    print("LL ", uid)
    res=chatbot.objects.filter(LOGIN=uid)
    print(res)
    ar=[]
    for i in res:
        ar.append({
            "id":i.id,
            "date":i.date,
            "type":i.type,
            "time":i.time,
            "msg":i.msg,
        })
    print(ar,"arrrrrrrrrrr")
    return JsonResponse({'status':"ok",'data':ar})


def view_casesuser(request):
    data=cases.objects.filter(USER=request.POST['uid'])
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "case_type":i.case_type,
            "description":i.description,
            "date":i.date,
            "status":i.status,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})


def add_cases(request):
    import datetime
    case_type = request.POST['case_type']
    description = request.POST['description']
    uid = request.POST['uid']
    print(case_type,description,uid)
    obj = cases()
    obj.case_type = case_type
    obj.description = description
    obj.date = datetime.datetime.now()
    obj.status = "pending"
    obj.USER_id = uid
    obj.save()
    return JsonResponse({"status":"ok"})

def send_complaint(request):
    import datetime
    complaint = request.POST['complaint']

    uid = request.POST['uid']
    print(complaint,uid)
    obj = complaints()
    obj.complaint = complaint

    obj.date = datetime.datetime.now()
    obj.reply = "pending"
    obj.reply_date = "pending"

    obj.USER_id = uid
    obj.save()
    return JsonResponse({"status":"ok"})


def case_manage_report(request):
    data=daily_report.objects.all()
    message=[]
    for i in data:
        message.append({
            "id":i.id,

            "reportdate":i.report_date,
            "summary":i.summary,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})



def viewrequestfromadvocate(request):

    data = requests.objects.all()
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "type":i.type,
            "date":i.date,
            "status":i.status,
            "case_type":i.CASES.case_type,
            "description":i.CASES.description,
            "casedate":i.CASES.date,
            "casestatus":i.CASES.status,
            "name":i.ADVOCATE.name,
            "email":i.ADVOCATE.email,
            "phone":i.ADVOCATE.phone,
            "qualification":i.ADVOCATE.qualification,
            "experience":i.ADVOCATE.experience,
            "advocatestatus":i.ADVOCATE.status,
            "adv_id":i.ADVOCATE.id,
            "photo":i.ADVOCATE.photo,
            "gender":i.ADVOCATE.gender,
            "proof":i.ADVOCATE.proof,

        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})


def send_feedback(request):
    print(request,"ok")
    import datetime
    feedbacks = request.POST['feedback']
    rating = request.POST['rating']
    id = request.POST['id']

    obj = feedback()
    obj.msg = feedbacks
    obj.rating = rating
    obj.date = datetime.datetime.now()
    obj.REQUEST_id = id
    obj.save()
    return JsonResponse({"status":"ok"})




def view_requeststatus(request):
    data = requests.objects.all()
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "type":i.type,
            "date":i.date,
            "status":i.status,
            "case_type":i.CASES.case_type,
            "description":i.CASES.description,
            "casedate":i.CASES.date,
            "casestatus":i.CASES.status,
            "name":i.ADVOCATE.name,
            "email":i.ADVOCATE.email,
            "phone":i.ADVOCATE.phone,
            "qualification":i.ADVOCATE.qualification,
            "experience":i.ADVOCATE.experience,
            "advocatestatus":i.ADVOCATE.status,
            "photo": i.ADVOCATE.photo,
            "gender": i.ADVOCATE.gender,
            "proof": i.ADVOCATE.proof,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})


import pandas as pd
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.ensemble import RandomForestClassifier
from sklearn.preprocessing import LabelEncoder
import numpy as np
from datetime import datetime


def predict_case_priority(case_objects):
    """
    AI-based case priority prediction function
    Args:
        case_objects: QuerySet of case objects
    Returns:
        Dictionary with case IDs and their predicted priorities
    """

    # Enhanced training data with more variety (status removed)
    training_data = {
        'description': [
            "murder case with multiple witnesses",
            "divorce settlement agreement",
            "corporate merger documentation",
            "criminal theft with evidence",
            "civil lawsuit for damages",
            "intellectual property infringement",
            "drug trafficking charges",
            "property dispute between neighbors",
            "bankruptcy filing",
            "sexual assault case with medical reports",
            "criminal case with forensic evidence",
            "child custody battle",
            "contract breach lawsuit",
            "fraud investigation case",
            "personal injury claim"
        ],
        'case_type': [
            "criminal", "family", "corporate", "criminal", "civil",
            "intellectual property", "criminal", "civil", "corporate", "criminal",
            "Criminal Case", "family", "civil", "criminal", "civil"
        ],
        'priority': [1, 3, 2, 1, 2, 1, 1, 3, 2, 1, 1, 2, 2, 1, 2]  # 1: High, 2: Medium, 3: Low
    }

    # Convert to DataFrame
    df_train = pd.DataFrame(training_data)

    # Feature engineering with error handling
    def extract_features(df, vectorizer=None, le_case_type=None, training=True):
        features = df.copy()

        # Text features from description
        if training:
            vectorizer = TfidfVectorizer(max_features=50, stop_words='english')
            desc_features = vectorizer.fit_transform(df['description']).toarray()
        else:
            desc_features = vectorizer.transform(df['description']).toarray()

        # Categorical features with error handling (only case_type now)
        if training:
            le_case_type = LabelEncoder()
            features['case_type_encoded'] = le_case_type.fit_transform(df['case_type'])
        else:
            # Handle unseen labels by mapping them to a default value
            features['case_type_encoded'] = df['case_type'].apply(
                lambda x: le_case_type.transform([x])[0] if x in le_case_type.classes_ else -1
            )

        # Date urgency feature - handle missing date column
        def calculate_urgency(date_str):
            try:
                if date_str and isinstance(date_str, str):
                    case_date = datetime.strptime(date_str, '%Y-%m-%d')
                    days_diff = (case_date - datetime.now()).days
                    return max(1, min(10, abs(days_diff)))
                else:
                    return 5  # Default urgency for missing dates
            except:
                return 5  # Default urgency

        # Check if 'date' column exists in the DataFrame
        if 'date' in df.columns:
            features['urgency_score'] = df['date'].apply(calculate_urgency)
        else:
            # If date column doesn't exist, use default urgency
            features['urgency_score'] = [5] * len(df)

        # Combine all features
        feature_columns = ['case_type_encoded', 'urgency_score']
        final_features = np.column_stack([
            features[feature_columns].values,
            desc_features
        ])

        if training:
            return final_features, vectorizer, le_case_type
        else:
            return final_features

    # Prepare training features
    X_train, vectorizer, le_case_type = extract_features(df_train, training=True)
    y_train = df_train['priority']

    # Train model
    model = RandomForestClassifier(n_estimators=100, random_state=42)
    model.fit(X_train, y_train)

    # Prepare current cases for prediction
    case_data = []
    case_ids = []

    for i, case in enumerate(case_objects):
        case_data.append({
            'description': getattr(case, 'description', ''),
            'case_type': getattr(case, 'case_type', ''),
            'date': getattr(case, 'date', '')  # Make sure this matches your model field name
        })
        case_ids.append(getattr(case, 'id', i))  # Use index as fallback ID

    if not case_data:
        return {}

    df_predict = pd.DataFrame(case_data)

    # Extract features for prediction with error handling
    try:
        X_predict = extract_features(df_predict, vectorizer, le_case_type, training=False)
    except Exception as e:
        # Fallback: use default priorities if prediction fails
        print(f"Prediction error: {e}")
        return fallback_priorities(case_ids, df_predict)

    # Make predictions
    try:
        predictions = model.predict(X_predict)
        prediction_probas = model.predict_proba(X_predict)
    except Exception as e:
        print(f"Model prediction error: {e}")
        return fallback_priorities(case_ids, df_predict)

    # Prepare results
    results = {}
    priority_labels = {1: "High", 2: "Medium", 3: "Low"}

    for i, case_id in enumerate(case_ids):
        # Handle cases where model might predict out-of-bounds values
        predicted_priority = min(max(predictions[i], 1), 3)  # Ensure between 1-3

        results[case_id] = {
            'predicted_priority': priority_labels[predicted_priority],
            'priority_score': int(predicted_priority),
            'confidence': float(np.max(prediction_probas[i])),
            'confidence_breakdown': {
                'high_priority': float(prediction_probas[i][0]) if len(prediction_probas[i]) > 0 else 0.0,
                'medium_priority': float(prediction_probas[i][1]) if len(prediction_probas[i]) > 1 else 0.0,
                'low_priority': float(prediction_probas[i][2]) if len(prediction_probas[i]) > 2 else 0.0
            }
        }

    return results


def fallback_priorities(case_ids, df_predict):
    """Fallback method when ML prediction fails"""
    priority_rules = {
        'criminal': 1,
        'criminal case': 1,
        'intellectual property': 1,
        'fraud': 1,
        'murder': 1,
        'assault': 1,
        'theft': 1,
        'drug': 1,
        'family': 3,
        'divorce': 3,
        'custody': 3,
        'corporate': 2,
        'civil': 2,
        'contract': 2,
        'property': 2,
        'bankruptcy': 2
    }

    results = {}
    for i, case_id in enumerate(case_ids):
        case_type = str(df_predict.iloc[i]['case_type']).lower()
        description = str(df_predict.iloc[i]['description']).lower()

        # Determine priority based on rules
        priority_score = 2  # Default to Medium

        # Check case type first
        for key, score in priority_rules.items():
            if key in case_type:
                priority_score = score
                break

        # If not found in case type, check description
        if priority_score == 2:
            for key, score in priority_rules.items():
                if key in description:
                    priority_score = score
                    break

        priority_labels = {1: "High", 2: "Medium", 3: "Low"}

        results[case_id] = {
            'predicted_priority': priority_labels[priority_score],
            'priority_score': priority_score,
            'confidence': 0.7,  # Moderate confidence for rule-based approach
            'confidence_breakdown': {
                'high_priority': 0.7 if priority_score == 1 else 0.1,
                'medium_priority': 0.7 if priority_score == 2 else 0.1,
                'low_priority': 0.7 if priority_score == 3 else 0.1
            },
            'note': 'Rule-based prediction (ML failed)'
        }

    return results


from textblob import TextBlob
def user_view_feedback(request):
    data = feedback.objects.filter(REQUEST__ADVOCATE=request.POST['adv_id'])
    message = []

    for i in data:
        # Perform sentiment analysis
        sentiment = analyze_sentiment(i.msg)

        print(i.REQUEST)
        print(i.REQUEST.CASES)

        message.append({
            "id": i.id,
            "message": i.msg,
            "date": i.date,
            "rating": i.rating,
            "user":i.REQUEST.CASES.USER.name,
            "sentiment": sentiment['sentiment'],
            "sentiment_score": float(sentiment['score']),
            "sentiment_color": sentiment['color'],
            "sentiment_emoji": sentiment['emoji']
        })

    return JsonResponse({'status': 'ok', 'data': message})


def analyze_sentiment(text):
    """
    Analyze sentiment of feedback text
    Returns: sentiment label, score, color and emoji
    """
    try:
        # Using TextBlob for sentiment analysis
        blob = TextBlob(str(text))
        sentiment_score = blob.sentiment.polarity  # -1 to 1

        # Categorize sentiment
        if sentiment_score > 0.1:
            return {
                'sentiment': 'Positive',
                'score': round(sentiment_score, 2),
                'color': '#4CAF50',  # Green
                'emoji': '😊'
            }
        elif sentiment_score < -0.1:
            return {
                'sentiment': 'Negative',
                'score': round(sentiment_score, 2),
                'color': '#F44336',  # Red
                'emoji': '😞'
            }
        else:
            return {
                'sentiment': 'Neutral',
                'score': round(sentiment_score, 2),
                'color': '#FF9800',  # Orange
                'emoji': '😐'
            }
    except Exception as e:
        # Fallback in case of error
        return {
            'sentiment': 'Neutral',
            'score': 0.0,
            'color': '#FF9800',
            'emoji': '😐'
        }


# Alternative using VADER sentiment analysis (if you prefer)
def analyze_sentiment_vader(text):
    """
    Alternative sentiment analysis using VADER
    Requires: pip install vaderSentiment
    """
    from vaderSentiment.vaderSentiment import SentimentIntensityAnalyzer

    analyzer = SentimentIntensityAnalyzer()
    sentiment_scores = analyzer.polarity_scores(str(text))
    compound_score = sentiment_scores['compound']

    if compound_score >= 0.05:
        return {
            'sentiment': 'Positive',
            'score': round(compound_score, 2),
            'color': '#4CAF50',
            'emoji': '😊'
        }
    elif compound_score <= -0.05:
        return {
            'sentiment': 'Negative',
            'score': round(compound_score, 2),
            'color': '#F44336',
            'emoji': '😞'
        }
    else:
        return {
            'sentiment': 'Neutral',
            'score': round(compound_score, 2),
            'color': '#FF9800',
            'emoji': '😐'
        }
    

def sendrequesttoadvocatefromuser(request):
    import datetime
    cid = request.POST['cid']
    id = request.POST['id']
    if requests.objects.filter(CASES_id=cid, ADVOCATE_id=id, type="user").exists():
        return JsonResponse({"status":"already sent"})
    obj = requests()
    obj.CASES_id = cid
    obj.ADVOCATE_id = id
    obj.date = datetime.datetime.now()
    obj.type = "user"
    obj.status = "pending"
    obj.save()
    return JsonResponse({"status":"ok"})


def view_requeststatus_user(request):

    data = requests.objects.filter(CASES=request.POST['cid'],type="user")
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "type":i.type,
            "date":i.date,
            "status":i.status,
            "case_type":i.CASES.case_type,
            "description":i.CASES.description,
            "casedate":i.CASES.date,
            "casestatus":i.CASES.status,
            "name":i.ADVOCATE.name,
            "email":i.ADVOCATE.email,
            "phone":i.ADVOCATE.phone,
            "qualification":i.ADVOCATE.qualification,
            "experience":i.ADVOCATE.experience,
            "advocatestatus":i.ADVOCATE.status,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})
 

def update_case(request):
    import datetime
    id = request.POST['id']
    case_type = request.POST['case_type']
    description = request.POST['description']
    cases.objects.filter(id=id).update(case_type=case_type,description=description,date=datetime.datetime.now())
    return JsonResponse({"status":"ok"})


def closecases(request):
    import datetime
    id = request.POST['id']
    cases.objects.filter(id=id).update(status="closed")
    return JsonResponse({"status":"ok"})



def choosenadvocate(request):
    data = requests.objects.filter(CASES=request.POST['cid'],status="accepted")
    message=[]
    for i in data:
        message.append({
            "id":i.ADVOCATE.id,
            "rid":i.id,
            "cid":i.CASES.id,
            "name":i.ADVOCATE.name,
            "email":i.ADVOCATE.email,
            "phone":i.ADVOCATE.phone,
            "qualification":i.ADVOCATE.qualification,
            "experience":i.ADVOCATE.experience,
            "advocatestatus":i.ADVOCATE.status,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})



def send_request(request):
    import datetime
    cid = request.POST['case_id']
    id = request.POST['advocate_id']    
    print   (cid,id)
    if requests.objects.filter(CASES_id=cid, ADVOCATE_id=id, type="advocate").exists():
        return JsonResponse({"status":"already sent"})
    if requests.objects.filter(CASES_id=cid, ADVOCATE_id=id).exists():
        return JsonResponse({"status":"already sent"})
    obj = requests()
    obj.CASES_id = cid
    obj.ADVOCATE_id = id
    obj.date = datetime.datetime.now()
    obj.type = "advocate"
    obj.status = "pending"
    obj.save()
    return JsonResponse({"status":"ok"})
 
def advview_feedback(request):
    print(request.POST['adv_id'])
    data=feedback.objects.filter(REQUEST__ADVOCATE=request.POST['adv_id'])
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "message":i.msg,
            "rating":i.rating,
            "date":i.date,
            "user":i.REQUEST.CASES.USER.name,
            "email":i.REQUEST.CASES.USER.email,
        })
        print(message)

    return JsonResponse({'status': 'ok', 'data': message})



def userview_requestsendadvocate(request):

    # data = requests.objects.filter(CASES__USER=request.POST['uid'],status="pending",type="advocate")
    data = requests.objects.filter(CASES__USER=request.POST['uid'],type="advocate")
    message=[]
    for i in data:
        message.append({
            "id":i.id,
            "type":i.type,
            "date":i.date,
            "status":i.status,
            "case_type":i.CASES.case_type,
            "description":i.CASES.description,
            "casedate":i.CASES.date,
            "casestatus":i.CASES.status,
             "name":i.ADVOCATE.name,
            "email":i.ADVOCATE.email,
            "phone":i.ADVOCATE.phone,
            "qualification":i.ADVOCATE.qualification,
            "experience":i.ADVOCATE.experience,
            "advocatestatus":i.ADVOCATE.status,
        })
        print(message)
    return JsonResponse({'status': 'ok', 'data': message})

def user_accept_request(request):
    cid=request.POST['request_id']
    requests.objects.filter(id=cid).update(status='accepted')
    cid = requests.objects.get(id=cid).CASES_id
    cases.objects.filter(id=cid).update(status='ongoing')   
    return JsonResponse({'status': 'ok'})



def user_reject_request(request):
    cid=request.POST['request_id']
    print(cid,"kkkkkkkkkkkkkk")
    requests.objects.filter(id=cid).update(status='rejected')   
    return JsonResponse({'status': 'ok'})




def delete_daily_report(request):
    id=request.POST['id']
    daily_report.objects.filter(id=id).delete()
    return JsonResponse({'status': 'ok'})


def delete_hearing_date(request):
    id=request.POST['id']
    hearing_date.objects.filter(id=id).delete()
    return JsonResponse({'status': 'ok'})




def forgotemail(request):
    import random
    import smtplib
    email = request.POST['email']
    print(email)
    data = User.objects.filter(username=email)
    print(data)
    if data.exists():
        otp = str(random.randint(000000, 999999))
        print(otp)
        # *✨ Python Email Codeimport smtplib*

        from email.mime.text import MIMEText
        from email.mime.multipart import MIMEMultipart

        # ✅ Gmail credentials (use App Password, not real password)
        try:
            sender_email = projectemail
            receiver_email = email # change to actual recipient
            app_password = apppassword
            # Setup SMTP
            server = smtplib.SMTP("smtp.gmail.com", 587)
            server.starttls()
            server.login(sender_email, app_password)

            # Create the email
            msg = MIMEMultipart("alternative")
            msg["From"] = sender_email
            msg["To"] = receiver_email
            msg["Subject"] = "🔑 Forgot Password "

            # Plain text (backup)
            # text = f"""
            # Hello,

            # Your password for Smart Donation Website is: {pwd}

            # Please keep it safe and do not share it with anyone.
            # """

            # HTML (attractive)
            html = f"""
                <!DOCTYPE html>
                <html>
                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Password Reset OTP</title>
                </head>
                <body style="font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
                            line-height: 1.6; color: #333; max-width: 600px; margin: 0 auto; padding: 20px;">

                    <div style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); 
                                padding: 30px; text-align: center; border-radius: 10px 10px 0 0;">
                        <h1 style="color: white; margin: 0; font-size: 28px;">
                            🔐 Smart Donation
                        </h1>
                    </div>

                    <div style="background-color: #f9f9f9; padding: 40px 30px; border-radius: 0 0 10px 10px; 
                                border: 1px solid #eaeaea;">

                        <h2 style="color: #2d3748; margin-top: 0;">Password Reset Request</h2>

                        <p style="color: #4a5568; font-size: 16px;">
                            Hello,
                        </p>

                        <p style="color: #4a5568; font-size: 16px;">
                            You requested to reset your password. Use the OTP below to proceed:
                        </p>

                        <div style="background: white; border-radius: 8px; padding: 20px; 
                                    text-align: center; margin: 30px 0; border: 2px dashed #cbd5e0;">
                            <div style="font-size: 32px; font-weight: bold; letter-spacing: 10px; 
                                        color: #2c7be5; margin: 10px 0;">
                                {otp}
                            </div>
                            <div style="font-size: 14px; color: #718096; margin-top: 10px;">
                                (Valid for 10 minutes)
                            </div>
                        </div>

                        <p style="color: #4a5568; font-size: 16px;">
                            Enter this code on the password reset page to complete the process.
                        </p>

                        <div style="background-color: #fef3c7; border-left: 4px solid #d97706; 
                                    padding: 15px; margin: 25px 0; border-radius: 4px;">
                            <p style="color: #92400e; margin: 0; font-size: 14px;">
                                ⚠️ <strong>Security tip:</strong> Never share this OTP with anyone. 
                                Our team will never ask for your password or OTP.
                            </p>
                        </div>

                        <p style="color: #718096; font-size: 14px;">
                            If you didn't request this password reset, please ignore this email or 
                            contact our support team if you have concerns.
                        </p>

                        <hr style="border: none; border-top: 1px solid #e2e8f0; margin: 30px 0;">

                        <p style="text-align: center; color: #a0aec0; font-size: 12px;">
                            This is an automated email from Smart Donation System.<br>
                            © {datetime.now().year} Smart Donation. All rights reserved.
                        </p>

                    </div>
                </body>
                </html>
                """

            # Attach both versions
            # msg.attach(MIMEText(text, "plain"))
            msg.attach(MIMEText(html, "html"))

            # Send email
            server.send_message(msg)
            print("✅ Email sent successfully!", otp)

            # Close connection
            server.quit()

        except Exception as e:
            print("❌ Error loading email credentials:", e)
            return JsonResponse({'status': "ok", 'otpp': otp})

        return JsonResponse({'status': 'ok', 'otpp': otp})
    return JsonResponse({'status': "not found"})


def forgotpass(request):
    email = request.POST['email']
    npass = request.POST['password']
    cpass = request.POST['confirmpassword']
    print(email, npass, cpass)
    if npass == cpass:
        User.objects.filter(username=email).update(password=make_password(npass))
        return JsonResponse({'status': 'ok'})
    return JsonResponse({'status': 'invalid'})