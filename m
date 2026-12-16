Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412155;
	b=ZbCnHudbHy+6jpbwMjOVvwDxjv8d13ST3pD528ksq4MlUfDuN76pEdDTQPiH4HQFeqdg
	 mEoT+Xm/vkDo+kgSb0wMiJjQ/EK5KB3utOTGEI4OPr7NYy7bfsefTwNAyLK3GeUBE8dTO
	 XX/tqKuzTXrqUnniIJgrwMUKIuTIxYfF+za7PLdbgGFoIhrzlePS2c1rXUKChNosT3wy7
	 Ydk+/gy7dyiEGSZ+F+OiqYtNHkuSe/wEyr1eHaHcQfO0+3cFqGhGqTvQGgJxiCAKFPsO1
	 iiwTdfgsMCZEWpfmKMK0RODaLHuY8JXnsp0wo10SJinNCxnY0/ZhU/pwt5+hYBR4Z7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=E/ZN5IanaEj9fEw8me6t2sy/+BdfY6chClqbk3vytzc=;
	b=s8yeTqLA4YwIIwJzSQIen7SDDtzGYg3OIZpjHmwVvfuHe/Wnqd/+izO8BjU/DQ25FCK8
	 i06m1wgINVZKebS5nEw4ESAXfLHrRGym74Ow/tEKAo1xsXC6+mWQ/RdoQhuxuMvEW2F3h
	 8YrZMJQ/zfh+CdTzZZrRZfOrQWIJiMFlwiO+ZufCCyyjtLsyCPr7lRpVAXUY6OyJ56Gaa
	 oggN1Y/DOCbqJDpGTDmI8XuCqcdBS7mNtcA5PGOekKceGbu0rp7oqxkvfwv0s0fjjHucT
	 33EAb9mll6jor0S5rnpkjxiVUQQlAE+3SH0zRtPBef0v1tvHimevDBhM2WwbZ3NqPSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzNTNItJ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7EC606A320
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 09:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7EC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzNTNItJ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3869f03af6aso2113023eec.1
        for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 01:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412155; x=1798016955; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E/ZN5IanaEj9fEw8me6t2sy/+BdfY6chClqbk3vytzc=;
        b=bzNTNItJ+CgOrsgvvtFQqfpHyAqTE728cRwMAaS5J7/nyrog/GpcYork6tyditGu6f
         hDKeQKrKUwYtC5bdJQgxw0ZQmJWjJshkSg8VgQ7cGl305g2sBWJa0pEf7Sm22D1PXrqi
         oYASlMN81GMze2gv3iRsZF+Av2FfKUIp45B0eP/t+JKBWqThuZd8fWYtXXre11nUzjJx
         t6E/QwqfAHolOjeAjCUL9i+xHyR+VCsE0wYXRfZxgXUU2nXjYpHP3QmCuuEGr85cTu9k
         OzCGXLavWWoaudGcVUhYup8sOuUDmBleRavI2lEZLGzBiTBGUsA44vEjwyk+SwwS6jYs
         31aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412155; x=1798016955;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E/ZN5IanaEj9fEw8me6t2sy/+BdfY6chClqbk3vytzc=;
        b=h1ukOsN4Qh0+rOhnta4P/mQV1JN8D3Yy48iCpqynQWuejMMeZcg8xBUvumijcSYpeq
         w8MALZlOcvUgvVInyWBb9slHbdDKcJ9KT9CdKvpOei8SIrDcRM1AstThmlltXoI5cGdg
         tzBvGS0TS0SST+Ar/Lh5mXcpHxrKma8/ukxpsYWKPMXIHHRM0nyvZVV9kfl3dbMhG3L7
         TLVC4mITEz2kYDiNnbbvy1pCxSDsy4qSsbv5BYHMgkm/qgZyMwgImJjuuDPqAL87HDDq
         r1VtThNWea3ezCOiOTHyipdl1JuDyAkfzPQzeApz7GU6jBLZYwKcEp8yaOVIgAIWuVXc
         +0bA==
X-Gm-Message-State: AB4q+uGmkbUM+aAsV+cSBCOoI+GdqHl67x2ktLI1Q0+ax/PXz8aN8YLQ
	fjnh+03pzvjz4Nge/cpfGe81P5dblNnRMrEnABoPdFhyDTlx8IDo1JM=
X-Gm-Gg: AZFdTZesPxokXAVI+Yuck8YsM5DgvaDrwor9WTdRrRw3ewB21FFx6o3lC8oYTX40TDw
	LYD0Idn8xDhazl9MNuBHlK9hp67Ohrohf9p0aVS3o23520rsskJS7/JT/dqJn83/y1OpJPFlG80
	RzypFiUMoNkQjLWF8NbBNBzTlrXX2Dbd4fuMnP+Qf58XTGDRBS6+/3Ycn3DWN9Uu60tvahMWpPK
	NgVFY8q74ALXpOcpzf/fcSXZfvj+guD3ODPcUEIcg6GXQW/DGL7JSYZSI8daNL/KE+it3TQWp84
	cr0V9Gsbpe/STigoqhH2xx1Is8yJDBCUWnvRv1xM1os4o4LUI3ShqslShnC1zLJvOYs0/ImY252
	UjKmgDF98tYVO/AGlURj6iMRTmf+1j1QEF8pknrTDCXZEuhPU/ZbCrZEqLbJnCaY+cUbLks7Luc
	++HJWSW8gNKnsPzM43JDyQwSAaGIZP/UCADW2YuKtdqqYJgDjw1UlvT9yLj5UOYHxqeYUEigTWw
	uo5kwZCGAy9X0YTjNjo3xxkN7PRcHYGKjkp1V6LP4T9Lhd6/J/RBfW6L+8894brLKx2CailYumE
	ia1ELawmHaOOwpgQjQ5d2JyU4+SMjGEBw6l4E9DhIeQYgB8oJheEvihvuUOl
X-Received: by 2002:a05:7300:6d23:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-38a57a83803mr2322974eec.3.1797412154537;
        Wed, 16 Dec 2026 01:09:14 -0800 (PST)
Received: from github.com ([4.236.95.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm10376857eec.2.2026.12.16.01.09.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:09:14 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261216080634.11985-1-juanagusnicco@gmail.com>
References: <20261216080634.11985-1-juanagusnicco@gmail.com>
Subject: Re: [PATCH net v3] ipv4: ignore ICMP errors for IPv6 sockets that
 never send IPv4
Message-ID: <26eeaa6f-6eb2-e2ef-8875-4f0fed7dc785@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 09:09:13 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Juan,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline(2) regression:sched-bbr =
regression:sched-loss regression:sched-mem-pressure regression:sched-rr(4) =
regression:sched-serverlim(4) regression:sched-weak-secondary(4) =
validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  (16 improvements, 67 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/49753164936

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/e1808110ae=
90
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1245091


If there are some issues, you can reproduce them using =
the same environment as
the one used by the CI thanks to a docker image, e.=
g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" =
-w "${PWD}" --privileged --rm -it \
        --pull always =
mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.com/multipath-tcp/mptcp-upstream-virt=
me-docker


Please note that despite all the efforts that have been already=
 done to have a
stable tests suite when executed on a public CI like here, =
it is possible some
reported issues are not due to your modifications. =
Still, do not hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 =
Core)
