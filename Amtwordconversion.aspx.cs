using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.Services;
using System.Text;

public partial class Amtwordconversion : System.Web.UI.Page
{
    private static string[] units = { "Zero", "One", "Two", "Three",
    "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven",
    "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen",
    "Seventeen", "Eighteen", "Nineteen" };
    private static string[] tens = { "", "", "Twenty", "Thirty", "Forty",
    "Fifty", "Sixty", "Seventy", "Eighty", "Ninety" };


    protected void Page_Load(object sender, EventArgs e)
    {

    }

    public static string ConvertAmount(double amount)
    {
        try
        {
            Int64 amount_int = (Int64)amount;
            Int64 amount_dec = (Int64)Math.Round((amount - (double)(amount_int)) * 100);
            if (amount_dec == 0)
            {
                return ConvertToWord(amount_int) + " Only.";
            }
            else
            {
                return ConvertToWord(amount_int) + " Point " + ConvertToWord(amount_dec) + " Only.";
            }
        }
        catch (Exception e)
        {
            // TODO: handle exception  
        }
        return "";
    }

    public static string ConvertToWord(Int64 i)
    {
        if (i < 20)
        {
            return units[i];
        }
        if (i < 100)
        {
            return tens[i / 10] + ((i % 10 > 0) ? " " + ConvertToWord(i % 10) : "");
        }
        if (i < 1000)
        {
            return units[i / 100] + " Hundred"
                    + ((i % 100 > 0) ? " And " + ConvertToWord(i % 100) : "");
        }
        if (i < 100000)
        {
            return ConvertToWord(i / 1000) + " Thousand "
            + ((i % 1000 > 0) ? " " + ConvertToWord(i % 1000) : "");
        }
        if (i < 10000000)
        {
            return ConvertToWord(i / 100000) + " Lakh "
                    + ((i % 100000 > 0) ? " " + ConvertToWord(i % 100000) : "");
        }
        if (i < 1000000000)
        {
            return ConvertToWord(i / 10000000) + " Crore "
                    + ((i % 10000000 > 0) ? " " + ConvertToWord(i % 10000000) : "");
        }
        return ConvertToWord(i / 1000000000) + " Arab "
                + ((i % 1000000000 > 0) ? " " + ConvertToWord(i % 1000000000) : "");
    }
    [WebMethod]
    public  static string AmttowordConversion(string stAmt)
    {
        if (!string.IsNullOrEmpty(stAmt))
        {
            double loanamt = Convert.ToDouble(stAmt);
            string number = ConvertAmount(loanamt);
            return number;
        }
        else
        {
            return  "";
        }
    }
}