package beans;

//import java.sql.Date;
import java.util.Date;
public class Contacts {
private int cid;

private String cname;
private Date dateofb;
private String emailid;
private Long phone;
private String addres;


public int getCid() {
	return cid;
}
public void setCid(int cid) {
	this.cid = cid;
}

public String getCname() {
	return cname;
}
public void setCname(String cname) {
	this.cname = cname;
}
public Date getDateofb() {
	return dateofb;
}
public void setDateofb(Date dateofb) {
	this.dateofb = dateofb;
}
public String getEmailid() {
	return emailid;
}
public void setEmailid(String emailid) {
	this.emailid = emailid;
}
public Long getPhone() {
	return phone;
}
public void setPhone(Long phone) {
	this.phone = phone;
}
public String getAddres() {
	return addres;
}
public void setAddres(String addres) {
	this.addres = addres;
}



	
}
