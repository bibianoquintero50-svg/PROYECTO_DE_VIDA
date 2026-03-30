$numero=[float]$numero
>> $promedio=[float]$promedio
>> $suma=0
>> $i=[int]$i
>> $cantidad=[int]$cantidad
>> $par = [int]$par
>> $impar=[int]$impar
>> $mayor=[int]$mayor
>> $menor=[int]$menor
>>
>> $cantidad = Read-host "favor digitar cuantas notas seran"
>> for ($i = 1; $i -le $cantidad; $i++) {
>> $numero = Read-host "digite el numero"
>> $suma = $suma + $numero
>> if ($numero % 2 -eq 0){
>> $par = $par + 1
>> }
>> else{
>> $impar = $impar + 1
>> }
>> if ($i -eq 1){
>> $mayor = $numero
>> $menor = $numero
>> }
>> if ($numero -gt $mayor){
>> $mayor = $numero
>> }
>> if ($numero -lt $menor){
>> $menor = $numero
>> }
>>
>> }
>> $promedio = $suma / $cantidad
>> write-output "tu promedio fue de:$promedio"
>> write-output "tuvistes $par numeros pares y $impar numeros impares."
>> write-output "el numero mas grande fue $mayor y el mas pequeño fue $menor"