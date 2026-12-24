R.<t,y,z,q>=QQ['t,y,z,q'];
from sage.arith.power import generic_power;

def is_divisible_by(number, divisor):
    return number%divisor == 0;
    
def mobius(number):
    mobiusvalue=0
    if is_squarefree(number):
        mobiusvalue=1
        for kk in list(range(1,number+1)):
            if kk in Primes():
                if is_divisible_by(number,kk):
                    mobiusvalue=mobiusvalue*(-1)
    return mobiusvalue;

def mobiuspolynomial(number):
    mpolynomial=generic_power(t,number)
    for kk in list(range(2,number+1)):
        if is_divisible_by(number,kk):
            mpolynomial=mpolynomial+mobius(kk)*generic_power(t,number/kk)
    return mpolynomial/number;


def zeroarray(number):
    zerovector=list(range(1,number+1))
    for kk in list(range(0,number)):
        zerovector[kk]=0
    return zerovector
def exponentfunction(number):
    return number^2 - (number-number%2-3)
#for j in list(range(1,11)):
#    print('exponentfunction of' , j ,'is', exponentfunction(j))



mainnumber=21




multiplier=1
product=1
coefficientvector=zeroarray(mainnumber)
umultipliervector=zeroarray(mainnumber)
multipliervector=zeroarray(mainnumber)
polynomialvector=zeroarray(mainnumber)
extrafactorvector=zeroarray(mainnumber)
N=mainnumber-1
print('values of N are',list(range(1,N+1)))
extrafactor=1

choose=list(range(1,mainnumber+1))
for k in list(range(1,mainnumber)):
    choose[k]=choose[k-1]*(z-k+1)*(1/k)
        

M=0
for nnn in list(range(1,N+1)):
    M=M+1
    #print('The value of M is now',M,'. The value of N is',N)
    x=mobiuspolynomial(M)
    u=generic_power(t,M)
    nk=Integer((N-N%M)/M)
    umultipliervector[M]=generic_power((u-1),nk)
    ##This will eventually be needed to clear denominators
    polynomial=umultipliervector[M]
    #print('M=',M)
    #print('nk=',nk)
    #print('This is the value of the denominator for M =',M,':',umultipliervector[M].factor(),'for whatever follows')
    #print('This is term #',0,'for M =',M,':',polynomial.factor())
    #print('1')
    #print('1')
    multiplier=multiplier*(u-1)*(u-1)
    #print('multiplier=',multiplier.factor(),'This term should have degree:',M*(M+1))
    multipliervector[M]=multiplier
    ##This part of the code will eventually give the [(p-1)...(p^n-1)]^2 multiplier.
    extrafactor=extrafactor*generic_power(t,nnn-1)
    extrafactorvector[M]=extrafactor
    ##This part of the code will eventually give the p^{n(n-1)} muliplier.  
    for ik in list(range(1,nk+1)):
        #print('This is term #',ik,'for M =',M,':',generic_power((u-1),nk-ik).factor())
        #print(generic_power(y,ik*M))
        #print(choose[ik].subs(z=x).factor())
        polynomial=polynomial+(generic_power((u-1),nk-ik))*(generic_power(y,ik*M))*(choose[ik].subs(z=x))
        polynomialvector[M]=polynomial
    x=0
    u=0
    #print('The current polynomial vector is:', polynomialvector)
        
polynomialproduct=1
M=0
for nnn in list(range(1,N+1)):
    M=M+1
    polynomialproduct=polynomialproduct*polynomialvector[M]
    #print('polynomialproduct for',M,'is:')
    for mmm in list(range(1,M+1)):
        M=M
        #print(list(range(1,M+1)))
        #print(polynomialproduct.coefficient(y^mmm))
umultiplierproduct=1
M=0
for nnn in list(range(1,N+1)):
    M=M+1
    umultiplierproduct=umultiplierproduct*umultipliervector[M]
    #print('umultiplierproduct for M = ',M,' is ',umultiplierproduct.factor())
from sage.combinat.q_analogues import q_factorial
factorial=1
for k in list(range(3,N+1)):
    factorial=factorial*(k-2)
    actualfactorial=factorial/(k-2)
    #print('terms for',k,'are',(polynomialproduct.coefficient(y^k)).factor())
    coefficientvector[k]=(t-1)*polynomialproduct.coefficient(y^k)+polynomialproduct.coefficient(y^(k-1))
    #print('coefficient=',coefficientvector[k])
    dontforgettodivide=t-1
    coefficienttwo=coefficientvector[k]*multipliervector[k]
    ratio=coefficienttwo/dontforgettodivide
    print('n =',k)
    fullcount=t^(k*(k-1))*ratio
    fullcounttwo=fullcount/umultiplierproduct
    #Here we are dividing by the denominator
    #print('fullcount=',fullcount.factor())
    #print('This is the value we are interested in for n = ', k ,': fullcounttwo=',fullcounttwo.factor())
    fullcountnormalized=fullcounttwo/(q_factorial(k,t)*(t-1)^k)
    fullcountextranormalized=fullcountnormalized/(t^2-1)
    fullcountextraextranormalized=fullcountextranormalized/t^(exponentfunction(k))
    #----subvalue=1
    #-print('This is the value we are interested in for n = ', k ,': fullcounttwo=',fullcounttwo.factor())
    #-print('fullcountnormalized=',fullcountnormalized.factor())
    #-print('fullcountextranormalized=',fullcountextranormalized.factor())
    print('fullcountextraextranormalized=',fullcountextraextranormalized.factor())
    #fullcountnormalizedvalue=fullcountextraextranormalized.subs(t=subvalue)
    #----print('This is the value when we substitute t=',1,': normalizedvalue=',fullcountnormalizedvalue,'. Compare with ',actualfactorial)
    #it looks like there is some error with the compare function.
#polynomialvector[1].coefficient(y^2)
#print('N=',N)

#for i in list(range(2,N+1)):
    #print('i=',i)
    #print(multipliervector[i].factor())
