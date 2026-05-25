(: Inserción inválida - falta last_name :)

update insert
<employee employee_id="744">
  <first_name>Yury</first_name>
</employee>
into doc("/db/hr_xml/data/alber.moreno.xml")//employees

(: ========================= :)

doc("/db/hr_xml/data/alber_moreno.xml")//employee[@employee_id="744"]