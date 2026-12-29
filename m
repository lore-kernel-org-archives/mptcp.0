Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552130;
	b=M+8L0wds1BeifUscWfcD7GXQENb3U+uQ/oRl9cDuobcBLurFi0jD2jbuIbQynXV/Zfld
	 6IIyCj4cfTBUgzFtX1SPrjNrVZO4m4ZTWXLd/klB5V9tkg/ee1KMaA9HY4YoEhmT7mtWi
	 AZ/KCI9RLJGF2gD96peYkpfoP0BTO9MQJZPA1n7Gy9whYg1qFMD+CdzHJBXghRYuD6Y+6
	 u75V9/51q3ppzw4OGyyA4y9L+L96CKojJ6whxRY7e/CLVNPvgYF19hCnPylHtPWdrPboc
	 bT7dk9WT5TITN9ekbFRYS2E1p4vo+8fNxJvpq7YnYcBuTX3dkOr5yWH76AoeYbJz7pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=cOXWbJx6NBko6e1savaoylCh1p++KF6tXBNRnOn9oDA=;
	b=SMsd0Tys4fxnKf+/y7fDWKEAkEtP+22KfTWSWMA0CA8Ey3iHZeEmIuoSoQJ8DSDQnwiV
	 0h9WCn4OiZMkvZfSI8DQwNPvsjk/QsuTK3AFlmUF/Il0gMUk3XY3xRTSuOo85OEptjQcZ
	 tf0QkoCc+8WPkfCWibhZo6Jm8PhQdD2F7a4ktqnvcYRJgdF67ImSV52AvQ+nBXRuryFdG
	 PQt+tP8KLjpqeDW/ROBK9k7smXmplvSHPnJ1G4ZS0emZTavJiUcc7FuBLMz9B3kAyQnb2
	 GcxsN6UglGp/6KtaQmAjsRld+kd/ZWSZpnqBfKBojl7UYDtAW5DLPDDX9O1wjDkTfQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbMGqltX;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC606606A335
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 13:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC606606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbMGqltX
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso3843195a91.1
        for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 05:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552129; x=1799156929; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cOXWbJx6NBko6e1savaoylCh1p++KF6tXBNRnOn9oDA=;
        b=rbMGqltX0Sp0/errmVVzQMPUedmDEfp884n9RNzMj6VqaIN0uIvDlb6VJzBzmHhSTR
         uVnTUrPbEMLz8dWCysmzG573LxPbaC0OYPq9HCzESAb2pncVsCMf7mhprIn9VVhvW4CN
         w0AIZiMQee9D96coXpiLA7PbiKCrHF/D0Uzf9HDmmaYkIITJTmAic3d2LQRaRSL7dV6M
         Gecf2LVvR2MNAVQ0wN/QoBbpWF4WKmGCfa1XzdFrYAEYiKexDCPbxNQQqaWAOobD8hYc
         FMAXgO9mJLfB5KT2EthysBv5/CivALZdbnCUyFAShXNN8YGxKbiA5gaLLxwTuNhqazMJ
         Ps9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552129; x=1799156929;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cOXWbJx6NBko6e1savaoylCh1p++KF6tXBNRnOn9oDA=;
        b=F3y54a8RxRi48SCNUZhGUa+uASRtA/w8rv09ABpj3Wk3Fllo3BlnvAzkWto63Eej96
         GW5G+Hw85Vn6ajczl4ZFKTf8tGeEDaCq7xarIey0mePpOXLWJMSOTk4ifpYq/WrNINpm
         QqBcuSSG0XMTmuYXuBqGdqPQnldKhf6iwMWrz7338H6bE5imk7dp4Wp6TLGT4yso1uf0
         mRHl+aDtYnUcETK/PyB/F1nZ/fmQvPX0U5wsT2mApUFYtZzXXsKXvm8s9uXa3K6jvKUW
         Iwl/720RRWPTpDohVmgo/GARjmqfc4Stm551nbD/hDFcE2YelJgnvP8xt4JqiqghNba4
         btPg==
X-Gm-Message-State: AB4q+uGBAjdE6LewMMny56IXRjdpi4rcy8l3d3MOvBEmRTy7UhMi2V3A
	M6g7jGXxF0sMUnae8PdJ9wCj/vmp3vqyUNjT43TizgNOq5G72LrIE1zX8D1X
X-Gm-Gg: AZFdTZfIaDDhH8Pjm5HU533q8inhutSMsbR02sT4UnRXoJ688IrE/pW1JopMZb0g/YI
	LcXsc8bT6n48mlZSYMOdVMCuUJIMvQxq+BhfMMlbE+TxCpw2zXl9rACV83bIifN92hBrOXNEJ/7
	WYP/gBdiYyDzhBg8/BvA8+C4QkWlffMYyQn3pVQkeKSiiA7nEWAPgN+alirn9olHfRf8i7bFEHk
	WXbf52fly6buaPHZSi2vDjkjMe3ZYMU9TJbO3KXbkAxJTt76gMY00ojv3YtuC68zUrbT7DQjTiE
	fka3ZkIQVXvqpU5qf8K3m2Wtn2xv8N+AkjCWKhn1Xz8pLJJSB+nMQC7SR1tZqpBTyQxCq5TILtz
	t5sp/X7TEzsfjg3glznIXBw8a55eIwyVxjiWde/fq7VbTPKMUAyApkGf4ZoHo4Wo/6/z7FSVEha
	pmw8UBjCd2Rrt4VpsYn7KJDMzI3YcJL1OyS8Pr0XXjWynID5JK/1y9S/VH121sUH/E4KbQoAHXu
	JcdUInoBPfusR5qqyAclDSnlfWnfGuwbZM21kdTB032LLBEesnBHsF7RUkXmnYMJj6oE9okA1sb
	WB/BxRqXy+5W5ntGnuDj1PdHZuFcc24eSToAEx58vD71Vx0rVqeStxd/XTEp21rhfg==
X-Received: by 2002:a17:90b:3c08:b0:3bb:c133:3f48 with SMTP id 98e67ed59e1d1-3bbc1333ff9mr19446165a91.50.1798552128937;
        Tue, 29 Dec 2026 05:48:48 -0800 (PST)
Received: from github.com ([172.184.211.251])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm22453328b3a.53.2026.12.29.05.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:48:48 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
References:
 <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
Subject: Re: [PATCH mptcp-net v10 00/19] mptcp: pm: userspace: properly
 deal with the ID0 case
Message-ID: <893619e9-cc1c-2d43-96d6-003ebcd54151@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 29 Dec 2026 13:48:47 +0000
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

Hi Geliang,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline(4) regression:sched-bbr(7) =
regression:sched-bidir(2) regression:sched-clientlim =
regression:sched-mem-pressure regression:sched-rmem(6) =
regression:sched-rr(3) validation:sched-loss =E2=9A=A0=EF=B8=8F  (6 =
improvements, 114 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/52521290056

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/4abd2691d4f7
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1256109


If there are some issues, you =
can reproduce them using the same environment as
the one used by the CI =
thanks to a docker image, e.g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" -w "${PWD}" --privileged --rm -it \
        --pull always mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.=
com/multipath-tcp/mptcp-upstream-virtme-docker


Please note that despite =
all the efforts that have been already done to have a
stable tests suite when executed on a public CI like here, it is possible =
some
reported issues are not due to your modifications. Still, do not =
hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 Core)
