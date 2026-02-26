"""LegalAdvisor URL Configuration

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/2.0/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.conf import settings
from django.conf.urls.static import static
from django.contrib import admin
from django.urls import path

from app import views

urlpatterns = [
    path('admin/', admin.site.urls),
  #  path('',views.loginn),
   # path('admin_login',views.admin_login),
    #path('admin_home',views.admin_home),
   # path('add_advocate',views.add_advocate),
   #  path('view_advocate',views.view_advocate),
   #  path('accept_advocate/<id>',views.accept_advocate),
   #  path('reject_advocate/<id>',views.reject_advocate),
   #  path('view_user',views.view_user),
   #  path('view_cases',views.view_cases),
   #  path('view_feedback',views.view_feedback),
   #  path('view_complaints',views.view_complaints),
   #  path('send_reply/<id>',views.send_reply),
   #  path('send_reply_post/<id>',views.send_reply_post),
   #  path('change_password',views.change_password),
   #  path('admin_change_password',views.admin_change_password),

    path('register',views.register),
    path('logins',views.logins),
    path('view_user',views.view_user),
    path('view_advocate',views.view_advocate),
    path('view_complaints',views.view_complaints),
    path('view_feedback',views.view_feedback),
    path('view_cases',views.view_cases),
    path('view_caserequest',views.view_caserequest),
    path('view_daily_report',views.view_daily_report),
    path('verifiedadvocate',views.verifiedadvocate),
    path('sendreply',views.sendreply),
    path('accept_advocate',views.accept_advocate),
    path('reject_advocate',views.reject_advocate),
    path('view_accepted_advocate',views.view_accepted_advocate),
    path('admin_change_password',views.admin_change_password),

    path('accept_request',views.accept_request),
    path('reject_request',views.reject_request),
    path('view_daily_reportadvocate',views.view_daily_reportadvocate),
    path('view_casessendadvocate',views.view_casessendadvocate),
    path('view_profileadvocate',views.view_profileadvocate),
    path('view_requestsendadvocate',views.view_requestsendadvocate),
    path('view_hearing_dates', views.view_hearing_dates),


    path('add_daily_report',views.add_daily_report),
    path('accepted_request',views.accepted_request),
    path('add_hearing_dates',views.add_hearing_dates),






    path('view_daily_reportuser', views.view_daily_reportuser),
    path('view_profileuser',views.view_profileuser),
    path('view_hearing_datesuser',views.view_hearing_datesuser),
    path('view_reply',views.view_reply),
    path('uregister',views.uregister),
    path('user_change_password',views.user_change_password),
    path('view_advocateuser',views.view_advocateuser),
    path('view_casesuser',views.view_casesuser),
    path('add_cases',views.add_cases),
    path('send_complaint',views.send_complaint),
    path('case_manage_report',views.case_manage_report),
    path('viewrequestfromadvocate',views.viewrequestfromadvocate),
    path('send_feedback',views.send_feedback),
    path('view_requeststatus',views.view_requeststatus),
    path('adv_sendchat',views.adv_sendchat),
    path('adv_viewchat',views.adv_viewchat),
    path('user_sendchat',views.user_sendchat),
    path('user_viewchat',views.user_viewchat),
    path('add_chat',views.add_chat),
    path('view_chat',views.view_chat),
    path('user_view_feedback',views.user_view_feedback),
    path('deletecases',views.deletecases),
    path('sendrequesttoadvocatefromuser',views.sendrequesttoadvocatefromuser),
    path('view_requeststatus_user',views.view_requeststatus_user),
    path('update_case',views.update_case),
    path('choosenadvocate',views.choosenadvocate),
    path('send_request', views.send_request),
    path('advview_feedback', views.advview_feedback), 
    path('userview_requestsendadvocate', views.userview_requestsendadvocate),
    path('user_accept_request', views.user_accept_request),
    path('user_reject_request', views.user_reject_request),
    path('submit_feedback', views.send_feedback),
    path('closecases', views.closecases), 
    path('delete_daily_report', views.delete_daily_report),
    path('delete_hearing_date', views.delete_hearing_date),
path('forgotemail', views.forgotemail),
path('forgotpass', views.forgotpass),
    path('update',views.update),











]

urlpatterns += static(settings.MEDIA_URL,document_root=settings.MEDIA_ROOT)





















