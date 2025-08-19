package tools

import (
	"fmt"
	"math/rand"
	"time"

	"github.com/eryajf/go-ldap-admin/config"
	"github.com/patrickmn/go-cache"

	"strconv"

	"gopkg.in/gomail.v2"
)

// Store verification code in cache
var VerificationCodeCache = cache.New(24*time.Hour, 48*time.Hour)

func email(mailTo []string, subject string, body string) error {
	mailConn := map[string]string{
		"user": config.Conf.Email.User,
		"pass": config.Conf.Email.Pass,
		"host": config.Conf.Email.Host,
		"port": config.Conf.Email.Port,
	}
	port, _ := strconv.Atoi(mailConn["port"]) // Convert port type to int

	newmail := gomail.NewMessage()

	newmail.SetHeader("From", newmail.FormatAddress(mailConn["user"], config.Conf.Email.From))
	newmail.SetHeader("To", mailTo...)    // Send to multiple users
	newmail.SetHeader("Subject", subject) // Set email subject
	newmail.SetBody("text/html", body)    // Set email body

	do := gomail.NewDialer(mailConn["host"], port, mailConn["user"], mailConn["pass"])
	return do.DialAndSend(newmail)
}

func SendMail(sendto []string, pass string) error {
	subject := "LDAP Password Reset Successful"
	// Email body
	body := fmt.Sprintf("<li><a>Your new password is: %s </a></li>", pass)
	return email(sendto, subject, body)
}

// SendCode sends verification code
func SendCode(sendto []string) error {
	rnd := rand.New(rand.NewSource(time.Now().UnixNano()))
	vcode := fmt.Sprintf("%06v", rnd.Int31n(1000000))
	// Store verification code in cache for validation later
	VerificationCodeCache.Set(sendto[0], vcode, time.Minute*5)
	subject := "Verification Code - Password Reset"
	// Email content
	body := fmt.Sprintf(`<div>
        <div>
            Dear user, hello!
        </div>
        <div style="padding: 8px 40px 8px 50px;">
            <p>Your verification code is %s. For account security, this code is valid for 5 minutes. Please ensure this is your own operation and do not share it with others. Thank you for your understanding and usage.</p>
        </div>
        <div>
            <p>This is a system email, please do not reply.</p>
        </div>
    </div>`, vcode)
	return email(sendto, subject, body)
}

