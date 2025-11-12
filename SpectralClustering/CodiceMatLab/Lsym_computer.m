function Lsym = Lsym_computer(L,D)
    Lsym=(D^(-1/2))*L*(D^(-1/2));
    Lsym=max(Lsym,Lsym');
end