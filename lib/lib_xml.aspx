<script language="C#" runat="server">

   string gstrusuario="";
   string gstrempresa="";
   string gstrn_empresa="";
   string gstrn_usuario="";
   string gstrconexion = @"provider=sqloledb.1; user id=desarrollo; initial catalog=rjc_intranet; pwd=Sh29t*d7; data source=localhost\SQLEXPRESS";
  
   
	//escribir el xml
   private void writexml(string strxml, string strxsl)
	{
		try
		{
			//crear path para el xsl
			 string xslPath = Server.MapPath(strxsl); 
			 //Inicio de documento xml
			 XmlDocument doc = new XmlDocument();
			 doc.LoadXml(strxml);
				
			 //cargar el transformador del xsl
			 XslTransform transform = new XslTransform();
			 transform.Load(xslPath);
				
			 //crear un XmlTextWriter y transformar el documento
			 XmlTextWriter writer = new XmlTextWriter(Response.Output);
			 transform.Transform(doc, null, writer);
			
			//destruir los objetos
			 doc=null;
			 writer=null;
			 transform=null;
		 }
		 catch(Exception ex)
		 {
			Response.Write("error "+ ex.Message + " - xsl:"+strxsl + " - xml:"+strxml);
		 }
	 }


	//crear una nueva cookie
	private void cookie(string strnombre, string strvalor )
	{
		HttpCookie MyCookie = new HttpCookie("remu"+strnombre);
		DateTime now = DateTime.Now;

		strvalor=strvalor.Replace("á","[aa]");
		strvalor=strvalor.Replace("é","[ee]");
		strvalor=strvalor.Replace("í","[ii]");
		strvalor=strvalor.Replace("ó","[oo]");
		strvalor=strvalor.Replace("ú","[uu]");
		strvalor=strvalor.Replace("ñ","[nn]");

		MyCookie.Value = strvalor;
		MyCookie.Expires = now.AddHours(12);

		Response.Cookies.Add(MyCookie);
	}
   
	//leer una cookie
	private string getcookie(string strnombre)
	{
		HttpCookie MyCookie = Request.Cookies["remu"+strnombre];
		if (MyCookie==null)
		{
			return("");
		}
		else
		{
			string strvalor=MyCookie.Value;
			strvalor=strvalor.Replace("[aa]","á");
			strvalor=strvalor.Replace("[ee]","é");
			strvalor=strvalor.Replace("[ii]","í");
			strvalor=strvalor.Replace("[oo]","ó");
			strvalor=strvalor.Replace("[uu]","ú");
			strvalor=strvalor.Replace("[nn]","ñ");
			strvalor=strvalor.Replace("&","&amp;");

			return(strvalor);
		}

	}


	//Validar cookie
	private void valcookie()
	{
	
	
		if	(getcookie("idcliente") =="" )
		{
		Response.Redirect("/intranet/Prueba_login.aspx");
		}
		gstrempresa=getcookie("empresa");
		gstrusuario=getcookie("usuario");
		gstrn_empresa=getcookie("empresa_nombre");
        gstrn_usuario=getcookie("usuario_nombre");
		//gstrempresa="1";
		//gstrusuario="1";
		
		gstrconexion=gstrconexion.Replace("XXX",getcookie("idcliente"));
		//validar conexion
		string strsession = HttpContext.Current.Session.SessionID;
		string strsession2 = getcookie("idsession");
		if (strsession2.Length>0) strsession=strsession2;
		
		if	(gstrempresa =="" )
		{
Response.Redirect("/intranet/Prueba_login.aspx");
		}
		


	}


	//mostra mensaje de error
	private void mensaje_error(string strerror, string strpagina)
		{
		mensaje_error(strerror,strpagina,"../lib/error.xsl");
		}

	private void mensaje_error(string strerror, string strpagina, string strxsl)
		{
		string strxml="<documento>";
		strxml+="<pagina>" + strpagina.Replace("&","[and]") +"</pagina>";
		strxml+="<mensaje>" + strerror.Replace("<","").Replace(">","") +"</mensaje>";

		int inti;
		NameValueCollection coll;
		//Load Form variables into NameValueCollection variable.
		coll=Request.Form;
		// Get names of all forms into a string array.
		String[] arr1 = coll.AllKeys;
		for (inti = 0; inti < arr1.Length; inti++) 
		{
		   strxml+="<campos>";
		   strxml+="<nombre>" + arr1[inti] + "</nombre>";
		   strxml+="<valor>" + Request.Form[arr1[inti]] + "</valor>";
		   strxml+="</campos>";
		}
		strxml+="</documento>";
//Response.Write(strxml);
		writexml(strxml,strxsl);
		}

	//mostra mensaje
	private void mensaje(string strmensaje, string strpagina)
		{
			mensaje(strmensaje, strpagina	,"./lib/mensaje.xsl");
		}


	private void mensaje(string strmensaje, string strpagina, string strxsl)
		{
		string strxml="<salida>";
		strxml+="<pagina>" + strpagina.Replace("&","[and]") +"</pagina>";
		strxml+="<mensaje>" + strmensaje +"</mensaje>";

		int inti;
		NameValueCollection coll;
		//Load Form variables into NameValueCollection variable.
		coll=Request.Form;
		// Get names of all forms into a string array.
		String[] arr1 = coll.AllKeys;
		for (inti = 0; inti < arr1.Length; inti++) 
		{
		   strxml+="<campos>";
		   strxml+="<nombre>" + arr1[inti] + "</nombre>";
		   strxml+="<valor>" + Request.Form[arr1[inti]] + "</valor>";
		   strxml+="</campos>";
		}
		
		strxml+="</salida>";
		writexml(strxml,strxsl);
		}

	private void mensaje_error(string strmensaje, string strpagina_ret,string strpagina_gra, string strxsl)
		{
		string strxml="<salida>";
		strxml+="<pagina_retorno>" + strpagina_ret.Replace("&","[and]") +"</pagina_retorno>";
		strxml+="<pagina_envia>" + strpagina_gra.Replace("&","[and]") +"</pagina_envia>";
		strxml+="<mensaje>" + strmensaje +"</mensaje>";

		int inti;
		NameValueCollection coll;
		//Load Form variables into NameValueCollection variable.
		coll=Request.Form;
		// Get names of all forms into a string array.
		String[] arr1 = coll.AllKeys;
		for (inti = 0; inti < arr1.Length; inti++) 
		{
		   strxml+="<campos>";
		   strxml+="<nombre>" + arr1[inti] + "</nombre>";
		   strxml+="<valor>" + Request.Form[arr1[inti]] + "</valor>";
		   strxml+="</campos>";
		}
		
		strxml+="</salida>";
		writexml(strxml,strxsl);
		}
	//redireccionar la pagina
	private void redirect(string strpagina)
		{
			string strxml="<documento>";
			strxml+="<pagina>"+ strpagina.Replace("&","[and]") +"</pagina>";

			int inti;
			NameValueCollection coll;
			//Load Form variables into NameValueCollection variable.
			coll=Request.Form;
			// Get names of all forms into a string array.
			String[] arr1 = coll.AllKeys;
			for (inti = 0; inti < arr1.Length; inti++) 
			{
			   strxml+="<campos>";
			   strxml+="<nombre>" + arr1[inti] + "</nombre>";
			   strxml+="<valor>" + Request.Form[arr1[inti]] + "</valor>";
			   strxml+="</campos>";
			}


			strxml+="</documento>";
			writexml(strxml,"./menu_pag.xsl");
		}


	//retorna la fecha actual
   private string getdate()
   {
		DateTime d1 = DateTime.Now;

		string strfecha="";
		int intdia = d1.Day;
		if (intdia>9)
			strfecha+="" + intdia.ToString();
		else
			strfecha+="0" + intdia.ToString();

		int intmes = d1.Month;
		if (intmes>9)
			strfecha+="/" + intmes.ToString();
		else
			strfecha+="/0" + intmes.ToString();
		int intano = d1.Year;
		strfecha+="/" + intano.ToString();
		return(strfecha);
   }

	//enviar correo	
	private void mail(string strpara, string strtitulo, string strcuerpo)
	{
		try{

		string strde="rjccordero@programadecontabilidad.cl"; 

			System.Net.Mail.MailMessage omail = new System.Net.Mail.MailMessage();
			omail.From =  new System.Net.Mail.MailAddress(strde);
			omail.To.Add(strpara);
			omail.Subject = strtitulo;
			omail.Body = strcuerpo;
			omail.IsBodyHtml = true;
			System.Net.Mail.SmtpClient smtp = new System.Net.Mail.SmtpClient();
			smtp.Host = "mail.programadecontabilidad.cl";
			smtp.Credentials = new System.Net.NetworkCredential("rpoblete@programadecontabilidad.cl", "R2015poblete");
			smtp.Send(omail);
			omail=null;
		}
		catch(Exception ex)
		{
			string strerror=ex.Message;
			Response.Write(strerror);
			Response.End();
		}

	}
	
	
	//enviar correo	
	private void mail(string strpara, string strtitulo, string strcuerpo, string stradjunto)
	{
		try{

		string strde="dte@rjcfactura.com"; 

			System.Net.Mail.MailMessage omail = new System.Net.Mail.MailMessage();
			omail.From =  new System.Net.Mail.MailAddress(strde);
			omail.To.Add(strpara);
			omail.Subject = strtitulo;
			omail.Body = strcuerpo;
			omail.IsBodyHtml = true;
			
			if (stradjunto.Length>0)
			{
				System.Net.Mail.Attachment attachment;
				attachment = new System.Net.Mail.Attachment(stradjunto);
				omail.Attachments.Add(attachment);
			}
			
			System.Net.Mail.SmtpClient smtp = new System.Net.Mail.SmtpClient("smtpout.secureserver.net", 80);
			smtp.Credentials = new System.Net.NetworkCredential("dte@rjcfactura.com", "Sh29t*d7");
			smtp.Send(omail);
			omail=null;
		}
		catch(Exception ex)
		{
			string strerror=ex.Message;
			Response.Write(strerror);
			Response.End();
		}

	}
	
	
	//leer un archivo
	private string leer_archivo(string strarchivo)
	{
	   string arcPath = Server.MapPath(strarchivo); 	

	   System.IO.StreamReader st = new  System.IO.StreamReader(arcPath);
	   string strline=""; 
	   System.Text.StringBuilder strmensaje = new System.Text.StringBuilder();
	   int i=0;
       do	
	   {
		  strline=st.ReadLine();
		  strmensaje.Append(strline+"\n");
		  if(strline==null) i=1;
	   }
	   while(i==0);
	   st.Close(); 
	   st =null;
	   string strm=strmensaje.ToString();
	   strmensaje=null;

   	   return(strm);	

	}

	//leer un archivo
	private string leer_archivo_sp(string strarchivo)
	{
	   string arcPath = strarchivo; 	
		char c0=(char)13, c1=(char)10; 
	   System.IO.StreamReader st = new  System.IO.StreamReader(arcPath);
	   string strline=""; 
	   System.Text.StringBuilder strmensaje = new System.Text.StringBuilder();
	   int i=0;
       do	
	   {
		  strline=st.ReadLine();
		  strmensaje.Append(strline);
		  strmensaje.Append(c0);strmensaje.Append(c1);
		  if(strline==null) i=1;
	   }
	   while(i==0);
	   st.Close(); 
	   st =null;
	   string strm=strmensaje.ToString();
	   strmensaje=null;

   	   return(strm);	

	}


	//subnivel = 0 directorio actual, 1= (../) subdirectorio, 2= (../../)

	string getpath(int intsubnivel)
	{
		string strurl=Request.Url.ToString();
		string[] arr= strurl.Split('/');
		strurl="";
		int intnivel=1+ intsubnivel;
		for(int i=0 ; i<arr.Length-intnivel;i++)
		{
			if (i==2)
			{
				strurl+="localhost/";
			}
			else
			{
				strurl+=arr[i] + "/";
			}
		}
		return(strurl);

	}


	

	




	//retorna el nombre de la pagina actual
	//subnivel = 0 directorio actual, 1= (../) subdirectorio, 2= (../../)
	string getpagina(int intsubnivel)
	{
		string strurl=Request.Url.ToString();
		string[] arr= strurl.Split('?');
		strurl=arr[0];
		string strdir=getpath2(intsubnivel);
		return(strurl.Substring(strdir.Length-1,strurl.Length-strdir.Length+1));

	}

    void grabarerror(string strerror , string strfuncion )
	{
        try
		{

		}
		catch(Exception ex)
		{
			
        }
	}

	string getpath2(int intsubnivel)
	{
		string strurl=Request.Url.ToString();
		string[] arr= strurl.Split('/');
		strurl="";
		int intnivel=1+ intsubnivel;
		for(int i=0 ; i<arr.Length-intnivel;i++)
		{
			strurl+=arr[i] + "/";
		}
		return(strurl);

	}


	
  private string query(string strsql , OleDbConnection oconn, OleDbTransaction otrans)
       {
		try
        {
			 //crear un objeto command
            OleDbCommand ocmd = new OleDbCommand(strsql, oconn);
            ocmd.Transaction = otrans;
            //crear un objeto dataadapter
            OleDbDataAdapter oda = new OleDbDataAdapter(ocmd);
            //crear dataset
            DataSet ods = new DataSet("tabla");
            //copia los datos al dataset
            oda.Fill(ods, "fila");

            //comvierte el dataset a xml
            string strxml = ods.GetXml();

            ocmd = null;
            ods = null;
            oda = null;
            return( strxml);

        }
        catch (Exception ex)
        {
			throw ex;
        }
		}
           
       


    private int update(string strsql, OleDbConnection oconn, OleDbTransaction otrans)
	{
	try
	{
		     //crear un objeto command
            OleDbCommand ocmd = new OleDbCommand(strsql, oconn);
            ocmd.Transaction = otrans;
            //ejecutar update
            int intnum = ocmd.ExecuteNonQuery();

            ocmd = null;
            return( intnum);

	}
	catch (Exception ex)
        {
			throw ex;
        }
	}
        

    private string nodo(XmlElement oele, string strnodo ) 
	{
        string strvalor;
        if (oele.SelectSingleNode(strnodo)!=null )
        {
			strvalor = oele.SelectSingleNode(strnodo).InnerText;
        }
            
        else
		{
            strvalor = "";
		}
        return(strvalor);
    }

    //leer un nodo de un xmldocumento
    private string nodo(XmlDocument oele, string strnodo)
	{
        string strvalor;
        if (oele.SelectSingleNode(strnodo)!=null )
            strvalor = oele.SelectSingleNode(strnodo).InnerText;
        else
            strvalor = "";
        return(strvalor);
    }

	/*
	private string get_param(string strnombre)
	{
	
		ParametroNeg oneg = new ParametroNeg(gstrconexion);

		rjc.Xml oxmlneg =	oneg.search("",strnombre);
		if (oxmlneg.count()==0)
		{
			throw new Exception("No existe parametro " + strnombre);
		}

		return oxmlneg.get("valor");
	}
*/
	//recibir fecha yyyy-mm-ddThh:mm:ss retornar yyyy-mm-dd
	string formato_fecha_xml(string strfecha)
	{
		string strf=strfecha;
		strf=strf.Substring(0,10);
		return strf;
	}

	//recibir fecha yyyy-mm-ddThh:mm:ss retornar dd-mm-yyyy
	string formato_fecha(string strfecha)
	{
		string strf=strfecha;
		strf=strf.Substring(8,2)+"/"+strf.Substring(5,2)+"/"+strf.Substring(0,4);
		return strf;
	}
	
	public  string fecha_amdf(string fecha)
 {
		if ( fecha != null && fecha !="" )
		 fecha = fecha.Substring(6, 4) + fecha.Substring(3, 2) + fecha.Substring(0, 2);
		 else
			fecha = "";
	
		return fecha;
 
 
 }
 
 public  string fecha_dmaf(string fecha)
 {
		if ( fecha != null)
		 fecha = fecha.Substring(6, 2) + "/" + fecha.Substring(4, 2) + "/" + fecha.Substring(0, 4);
		else
			fecha = "";
			
		return fecha;
 
 
 }
 
 
 public  string valida_datof(string dato)
 {
 
		if ( dato == null)
			dato="";
			
		string dato_valida=  dato.Replace(".","");
		  dato_valida=  dato_valida.Replace(",",".");
		 
		  float output;
        bool numerico= float.TryParse(dato_valida, out output);
		 
		 if ( numerico == true )
			dato = dato_valida;
		 
		 if  ( dato == "" )
			dato = "null";
		else
			dato = "'" + dato + "'";
		 
		 
	
		return dato;
 
 
 }
 
 public  string valida_datofn(string dato)
 {
 
		if ( dato == null)
			dato="";
			
		string dato_valida=  dato.Replace(".","");
		  dato_valida=  dato_valida.Replace(",",".");
		 
		  float output;
        bool numerico= float.TryParse(dato_valida, out output);
		 
		 if ( numerico == true )
			dato = dato_valida;
		 
		 if  ( dato == "" )
			dato = "null";
		
		 
		 
	
		return dato;
 
 
 }
 
 public  string valida_datof2(string dato, string nombre)
 {
 
		string dato_valida=  dato.Replace(".","");
		  dato_valida=  dato_valida.Replace(",",".");
		 
		  float output;
        bool numerico= float.TryParse(dato_valida, out output);
		 
		 if ( numerico == true )
			dato = dato_valida;
		 
		 if  ( dato == "" )
			dato = "null";
		else
			dato = "'" + dato + "'";
		 
			
		
		
		 if  ( dato == "null" )
			dato = nombre;
		
		 
	
		return dato;
 
 
 }
 
 
 public  string valida_datof3(string dato, string nombre)
 {
 
		string dato_valida=  dato.Replace(".","");
		  dato_valida=  dato_valida.Replace(",",".");
		 
		  float output;
        bool numerico= float.TryParse(dato_valida, out output);
		 
		 if ( numerico == true )
			dato = dato_valida;
		 
		 if  ( dato == "" )
			dato = "null";
		
		 
			
		
		
		 if  ( dato == "null" )
			dato = nombre;
		
		 
	
		return dato;
 
 
 }
 

 public  string nodo_textof(XmlNode nodo,string tipo)
 {
 
		string texto = "";
	
		 if (nodo != null)
			texto = nodo.InnerText;
		 
			
			if ( tipo == "n" && texto == "")
					texto = "0";
		
		return texto;
 
 
 }
	

	
</script>
