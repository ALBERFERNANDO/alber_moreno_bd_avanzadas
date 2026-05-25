(: ========================= :)
(: CONSULTA 1 - XPath simple :)
(: ========================= :)

doc("/db/hr_xml/data/alber_moreno.xml")/hr/employees/employee

(: ========================= :)
(: CONSULTA 2 - FLWOR :)
(: ========================= :)

for $e in doc("/db/hr_xml/data/alber_moreno.xml")/hr/employees/employee
let $first := $e/first_name
let $last := $e/last_name
where $first != "" and $last != ""
order by $first
return
<employee id="{$e/employee_id}">
  <full_name>{$first} {$last}</full_name>
</employee>


(: ========================= :)
(: CONSULTA 3 - JOIN employees + departments :)
(: ========================= :)

let $data := doc("/db/hr_xml/data/alber_moreno.xml")
for $e in $data/hr/employees/employee
for $d in $data/hr/departments/department
for $j in $data/hr/jobs/job
where xs:string($e/department_id) = xs:string($d/department_id)
and xs:string($e/job_id) = xs:string($j/job_id)
return
<resultado>
  <employee>{concat($e/first_name, " ", $e/last_name)}</employee>
  <department>{$d/department_name/text()}</department>
  <job>{$j/job_title/text()}</job>
</resultado>


(: ========================= :)
(: CONSULTA 4 - xmlelement + xmlattributes :)
(: ========================= :)

for $e in doc("/db/hr_xml/data/alber_moreno.xml")/hr/employees/employee
return
element empleado {
  attribute id {$e/employee_id},
  element nombre {data($e/first_name)},
  element salario {data($e/salary)}
}


(: ========================= :)
(: CONSULTA 5 - xmlforest :)
(: ========================= :)

for $e in doc("/db/hr_xml/data/alber_moreno.xml")/hr/employees/employee
return
<employee>
  { $e/first_name, $e/job_id, $e/salary, $e/email }
</employee>


(: ========================= :)
(: CONSULTA 6 - xmlagg :)
(: ========================= :)

<employees>
{
  for $e in doc("/db/hr_xml/data/alber_moreno.xml")/hr/employees/employee
  return <employee>{$e/first_name}</employee>
}
</employees>