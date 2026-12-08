Vdc = 650;
V_p = 10;
V_ref = 8;

f_n = 50;
f_p = 2000;

omega_ref =[0 100 100 150 150 80 80];


Rs = 0.5968;
Vn_LL = 400;
p = 2;

Vn = Vn_LL/sqrt(3);
Vn_pk = sqrt(2)*Vn;

I_boost = 15;
V_boost_pk = sqrt(2)*Rs*I_boost;

f_ref = 40;
Ts_control = 5e-6;

n_sync_rpm = 60*f_ref/p;
wm_sync = 2*pi*f_ref/p;

Kp_PI = 0.025;
Ki_PI = 0.2;