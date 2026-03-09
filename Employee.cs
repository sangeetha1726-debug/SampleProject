using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace EmployeeManagementSystem
{
    public abstract class Employee
    {
        public int EmployeeID { get; set; }
        public string Name { get; set; }
        public string Department { get; set; }

        public abstract decimal CalculateSalary();

        public string GetEmployeeDetails()
        {
            return $"Employee ID: {EmployeeID}, Name: {Name}, Department: {Department}";
        }
    }

}
