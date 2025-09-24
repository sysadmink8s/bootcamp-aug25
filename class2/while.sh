# while true; do
#   echo "Press [CTRL+C] to stop.."
#   sleep 1
# done

a=3
while [ $a -lt 10 ]; do #Lo coloco entre corchetes porque dicha expresion necesita ser evaluada
echo $a
a=`expr $a + 1`
#echo $a
done