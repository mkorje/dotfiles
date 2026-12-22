{
  services.openssh.settings.AllowUsers = [ "compute-scheduler" ];

  services.compute = {
    worker = {
      gpu.enable = true;
      criu.enable = true;
    };
    scheduler = {
      enable = true;
      identityFile = "/persist/compute/keys/dispatch";
      identityType = "mldsa44-ed25519";
      authorizedKeys = [
        "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIPVftKGc+AVYsJYliE/kJRi/3iGNtxkaynqbt5irPRIyAAAAC3NzaDpjb21wdXRl ssh:compute"
        "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBCYUxfdCgh+OrlwId1mRUJcFUjCi1Ym6uUgK4z6jw6CO8mErWne2x6bt5u3swDtT1fOdje9qfMXWRr0GaiPvFXE= mkorje@auseklis compute"
      ];
      workers = {
        meness = {
          local = true;
          publicKey = "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVA0rZGsp7yiYLDkDPfonknr7PNyYU+3dASa7ph5UuhV62XPjGdzyW9VZdXoGNFgWzjVg6FX4zBBTk4S5FHDmwQMgFMejDRAMFOGupFfgWmnPNV87hbL993lMhBARi/Y8eRGiKoNWX5cBgZd8fWYW0FqSyb3DeCyISLZAfDC992eUPQePF6LaLfr8tvSvwFwPCWtxyldB80gTsyNGxIaRlhjL66N5sAJuKoEPWagayG47wRK21Cegv4gsIwdIG29Z4xXqFJMqU2SS1NfSzGmhz8WWUrGLQjd6nooAfaZDuNSUHW35LS8I4Im5XoWB2rZRV9SwcmVihAX2+dBhtcXEEixr9MLrTwso4UtGSK05rhLmio8TjJo7td5tx+qpAjDRUyNw5Kdu0GouV1Jy4irAuOCneQGjruP/oHE7Wj5GCQ5cH6e2oDy1047sl39nfxPZMO26Mc0kj4PDnwlvHOo8r3pug4TTpbsNiwoogSiQ2VnVhxXLLHf8+v4NohBl8+FZEYO68uTHGCgPqBo3RT34d/lOYDoiNLWLSI3aM7CSFBm8CymtdX01K4xUTCDTI5Duz9/xURDe4EkGfA2ocCWf/w7/vwgTXVJ6iMFQKDh8SkbtLpwJBtREvlWB12/VcV5rIqCZ5JgMPd6CrKV/bZ4ceFwtTvowjyxPzHboSNTJXBukIt5ljlf/dqIPTTluJFpVWwwegdouKeAxqSSCNq6RLuhbWV8GTN/uezaCPDSpYOO/zGizC1pF+25Ee3E+CDGH4gpeetVK5CXe5vXnaHFaY0pJ7e+9GTkD+oAL4Fc/hQa7WFr7Q27DlZ8EVlhNYH0PlDSGxfg9cdnCx4TvwWWctOY2MYmWH22rgp0jJWd891T+s+OzomX2bqOt2czZqqIMMuyIq+lHJ2N096EOykuwaai5a9U/k49ppnTiPeBWZlh9smhWH/FosgnYjS7QxKzB5d+uYe2b1vRoPLuaDyaFT62aozAqR9d1DTrgQyobKxcLUQI//x1DihRHl6QSexMYNPpdxq7vIQMNlVQuHI5JcUFd4Lc7YN5yilongiv594OiHAcIbekqqvrb15sFTOTqrtIke6xjw+yvcr2Lb7tm1SDskk/aNaTmRpAMwI9tqfUxgyRQc7q1YOihCnO0kanxgCt7djE+fOvKs3lDbPRjV66ALuRvcBZcnugS7qQhEHDIiXgaxGdQ6oZevZ+CrIqtF5LXaFqljzBLUXbQk826/yszPq1KzP8S2VIBE068Nfhpcs8R82KGRcD+6KDqEINZDk+mCfGOg3Nfgze/9nmm4jotEB7pPhjFIQDAhl9keF3E3cubAdbs0sPWddPtRD4vpKTB+hhnbLwnryQeCMJ9NeWZgAtcQgJ8OBuMgtBtEfqt8hwq+p1oKb2j5S14/69eDYJ0ABuFs00f9hGCmQL346Yj7UTyJzJb2BRy6BVSpodw4txXrHfoQTYUFbr0f5oH9nw4n6cD6X+hwkgwMPeCP2CE5WqG4XU72UnJn2zBrLyEGyMTIbBVWw3En3I8wyCHoHfFRIb5tU7jZzJKO9Jjtv4T+7hc3DuLNuVz0aNDYr9IGgkO3SVRB8TAuhmaSvEE+qJ+I8e1KBw14g8GROVNoqWvQ/WRR7lD0Sbf8ZrT/Rd2ewRSHRPYEkj6bzSG4jx7H7Q2rG2FLfJ6ISd3EP2fDbUi995d29Kq8MczSJ2Av50enkFruuLXsZFiL2VAb+7d5A2jHMv9Z86SZLZJCqRgQG49X0vyBNl34xk7oil5kZ4E0kB+zB4wfptTYpwN+Apfn3";
        };
        auseklis = {
          hostName = "172.16.2.100";
          publicKey = "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAyRDmwBR5i2qD22cMcQEey540XMHG7KO4EGzGlppcLxYN53+UpaufexyYuxMFD3GYkl9GE499/sX8gt1U5/ZUeg7fHt1h9I/COPKXWW5zEyUmKW66iGZz4QCVNH70eKKu6qYT042A4RcZRIyx0n3iSDO4GvwbTewmJzNhFfjWqasr0DLt1Wq1N/+1qGSS60DGzxJyWNtlPRXEDEVth0WNJg+YKUwguxG/sIpogBvd49lNkBxOCT4Ph/V+aElISooVBXoh/oyLVX1UWLNH5TyN70SwZxIvKq6wmDWVe3ISp8NMRSXK+zA/dBbHY+oTTIAx/Dob9q9P4cB4RhOEfq6peYfWBATpTiZYFuFurmBtwBLZUjWKpDTDv+r+xT38On98SVV5fuDsZESzUPB4jPHad3/Rcz+nNuMnPpTXK4p4Z3RJIblj2r42xwkc2EtbEBNm2HweIhduNubu3A9M70zKpZtf0wglzB6uOMx0flgdJBbg7dTUXY59vJGuNAx0K5/ZvcIHofkEV2dBIbDxsMoZBgJKzRFmdn5WGiuHIpxpMjiVikDBT+EAQP4iGibRMvn4MuvSemHcS3MSFkmeeI1WdFYZN5QAhTXUpogsC/sum0nj9Rx1iLW6ETAEVabY+LMYplhh/2UZlmfrXrzJv//27T8BBjvS4XvJv76dNkVnFAFsgAObSZNx/k16KbTrlmyHFNE543X0Bd6sZlpvQrkA9sfhY6ZETCK3aRgZpfzdir7DO+zx8O7YxG0z9cVje6TidGYTKO/5uW+0jn46/7l3vyjjafea/Cb3E4zA3O/aggqKMoFu/+0/6YU1wE42ZjVCtwqpzWbBnJCn686+MBOxV0H0KwlZD34/o25WagEUfc26S+wVOLxsUFY/AwqrrhlEkLWjgGI+uUmpCEYtghKmh6wevN9J0oxxPF1Iuek8Ij4tZAmZolDjEc+2KFwwHerHTZGCboEtz/joORcqZWgpZELwUhQ/CuXDTJQsD3sdHBSfoSn4PQZGIWNl3ZBsvGzDPLuyAFvQdY1NVZfFYEXZejhtbTojMPRMTXfi1SZ0aYEhCefFKtXLa5c5L2Da+yvnXW2xPE4nue60u33ors6FR5gRCM0uIHMCB9tKECmNvSJtZlZVbffFVWMVdzjDF/jPXndp2Ze+gdjnW+7+pW7nR+Yhm9qyhYoem4UxKl8gAu6WzsEk8IQs3we2z+IkPx3jeVyQD36ExX0Z8cUba1K1Rm9wmPmqjXpB3kKjFEFoSWiUewgyyZrRq2IzDCT30Cxesbt7LmBd7huejS3kbOg7pIW2JX+qR6P4Yi5EETo6Qa8oIistpBbnEe1/D9wVCwpBEGd0NnVzZZOwvXpYXU+LOXSG7A+EfItHLtM6NdQw6jjlzH4teAqO+zQjcWf9fh239KYSAGf0WAXGpHEgvOqPcm3kunoUtPyLb48RnEyxjj0c1pQAd5No1Lejp99KeR8R3SgDEB5Ugkut6C6BQoU6c+U0fR/e4BLevqAQXz0Rk+UtXjI1nXjZ5OVTxiIcC4DdL53NltbIZ0YbXEKQOQdtBJGOxfU0rXkjfVuwg2DutF98W2mhh3HTVU5amp3lrRCptS+MTDZIaOfFlI+GaO0EaY6SOzkmj+M9A6taqdb1dl23LygJY8oc3/W16YRe8CO0KzUN4n49WgfYn6bscgncNJoWguy71FZmSFQ6/0iQq1GdbzKz2S6QlyTWO2gS4XgCkzRjOh41eigHGsFRaA9Og/PKS6D07S88i94+KpGuOqoRh42kEHgW0Rdvqx26sbZ/";
          wake = {
            mac = "04:42:1a:e9:7c:58";
            broadcast = "172.16.255.255";
          };
        };
        laima = {
          hostName = "5.223.68.149";
          publicKey = "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAdKoTDMGifri1imSSHOkOOPd1/BNDMqnVe6CyBEEiemutayfPvWiUMIi4Iq/iCJgSlsljRLBzmwPraLjKQpd+GqyZMFdtzMmdu3/Z3aNGAFimzaC2doefSVFuNoNB3gXI8ozPNq32qPVsObhyf0ua91Z6LWBF5eb+R9iGJcl/I1HybOZLXuqw7U0O6/SxzG+pzqQTpT9cVhIRshdC008kS/SBO3kKF8jN8lrVCyxZeVcRRbp2IkS3pQLj72SRZGV9B4Q+a0+8+1fB3IcT1I3udTm0hXcYrqI7nN3dlWF9QSoSZm3bYQYXQ5MxZSl0WSqSgc2Dbh4wbCJbgk9goQQtzi9nNEHyu4mtc0fv06ZnoGmie98ut0k6teCdCfI4dY26WaAiKTVSG56bkTEwsXGGQteVKOEWxr4puEC/FQHkrJJ/L6dwmD8hK/KmU0O1mOL8XfLV79BYMH6ea29PuYaxCKMy3XfnvIz3pJEzMQTbiSqDGJUUVD/QaoUTHefgE6bP1wgtfbtl0l1opVHo9MlgvGfK0KNTYkW1YGd0P/Uvh/uorvMvdDiK2AIR3v9QqZa52S8UmtmaCDv8q9J1JLcTt0tosE2uOm3d9DTeJZ/V3RSywWux7ZkD6a2niO0Zp/r40bgLiaCxPsQpflioIr3qOxdeXMXOElSGYfl5ltai7apjYR8OauaBCfPflYeZ8W/Ix3DwaW07e0rrAu2ka4TMLBShrkuso810Arn3MPJRml/AyJwUdnlS5ne1h0CuNcaIc7yqZroAL97B4n/7tD8SsBDyv5I6oNbMVsmRQaFRtFVnBnEdZhXMJS9C2s3uyuMqp2GzoVPyxkPa5cdyga7LvdtkS/I5QtI3u74wBMCEpKVAf7zQpkv/sXB5us2f7k2v069u328H1dG4hjvfZAl6xrb3O9bsYBivnhl4keIyTSvaAaT89t6eVKrsSAqlffMwwnyWnAs3mONBz/+u9NBiIrEJrt7Wf3+jboCa6nrKlp+tIrb6ifscUkm6DsBFrbdx/uARtlR/DG024Xy60zZa/zCq/GhMBVuVj04uiRVkqGQyV11EYvzlpnFcn+G/viYacgu/oNzib8LHUbcqEoqo6Lo/N66FIZXdeBWNBlLrRFFHMlDGOokg5tlXmpYJan+bPBg19zBSWB6LcztkyqSzqPMAOXuI0YAX2AkrNRXfhsT2UeQcMUzbiAvUqEIULs8peF5W5vc+f1e4WegrHdYWlfyTlzxRkTods+DVPyvn8jA4a55SIkoqlfDIsD6TNIuCiC+K0FSLp1rRI/hgaGfNKSuin303bsBA8yFQAR50LKYEyCqBGw9F2YxgS6fK7nj+b+YGBKnnCjMgYgeeLnIH0i1VuQ19XTqjEt8tlOHf5mLcIZulaQsztiZ4Vaj+/q1RvKofaoaa+cwiMMdce5WDa/uKt20qld9W7MTeO7LLWGrs3eVHDQCS4CrG9EdtX8jrBWtfFX6WnF8mDSLCN64Ykv70XV7KFFaRox2YUuKX01GoLR/XA040vTrNySoInArGtm04k5LBz/wKU/PVelZEtBvY3Y7ugsheHbGjjhTdVRZlpBqHD+D6WvIKr9BScwidApkgi/913x0gZa6o3nwIe77T054c+DToiMw8jsy8pD3ICyNNpjVGJIyul617+UWbp0uSXjsKu3pQt104g391jauLC7RLnBIQ49rZv3aH9+XlZWt5sREur62yMNMcuhDW1kGQmlumVhLsO13e1AQkFtWMIdEdJeK1/rlzWROOTpqrSc06Jl4ftEeR5EYDVG0G";
        };
      };
    };
  };

  environment.persistence."/persist".directories = [
    {
      directory = "/var/lib/compute-scheduler";
      user = "compute-scheduler";
      group = "compute-scheduler";
      mode = "0700";
    }
  ];
}
