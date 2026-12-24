Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106229;
	b=D2fiqZPBRzwCHHc8ONmWLfpIjtW0jqfDGc5FFkyg7VFgoHqpl+W14+yMS0sGDppIcEyd
	 tEYbciA2CZulAMbK6wngx5qTVhWyf5/iEk5VtLuXuTyNs1HBNGaz6OTEp2XcyDvTgiu2+
	 zUWkSJJ/7lkmJNymxS4ONc9k3P1BzlAElNUlcZG4paP0pDyV+khRimu9tFA0voxJQBHAy
	 +OXvu7C90hIBogSP7KF5WgHGj35A4HKI+mM1IbjSejd8Noc+ZzZ+i5d/OjgUW84wJomoV
	 tPmEVzcz0ElJwIkdZaMXp0edFnJWwBhi0mIjWtxOHCngi8WaJiOnRcJiL6BQsDJ0tsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=c1FsDvR4WTGUj7KbBjYT4Cz3KB90atirStxAveuBQbc=;
	b=BvFvSVgO4rsfEV/skjK0bsJzM4JEjTHoDVKqf0qXGzZt8hbrHjZ1dZQ1pQbpEzWeXjQk
	 WDK5Al+HGCWMQrxqVvDxg/TVQaAKgeGBARsBtIlGGp/IWHOmm0ddOcnrlRD6agvfRIgEO
	 TK0qBwN/hvNwZGYiBkhWD2mz+8sU93XKs8K3CIRxGE1ImL81GSb1XBf6qgpNP71mOTB+Y
	 W8cqf4SQsb0GUsTEIPXh2kce9j9F+YqC2F+tc/yW+UhvrUtxohClvJjZJePqXP0h36RNn
	 ev+PjmkrfKfr1VrcoEsdOaS010ikb6ll0jZREXJkt9HwwLuN51MvIdKDzg+LoaYb3dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ww7uFsUJ;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96EA606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ww7uFsUJ
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-953020da262so366732985a.2
        for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 01:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106228; x=1798711028; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c1FsDvR4WTGUj7KbBjYT4Cz3KB90atirStxAveuBQbc=;
        b=Ww7uFsUJ/07eJE4ayJKbGRk3NJBiswBig/eZyVQn8uhH7YG2iuzTvnmZqLOCOrw4N7
         ixekCkPlplMVm09yuDUf7otXon9BYuqB5F5OA2OF9DHeHH1C0Wp8Qd4d+4oLP13wmR5H
         7BBHadDQQaf5EP8eZOdTDTJrERHGTWCQWSIEwz+y+d20wPZngb+Tnrcy4sHSfkbeJ+zK
         WEAz/gZKfgUqe5W65Z6ZVVGTt3V4tsbK4AxIIivwYvM1nbiSxb+FgLpJwwnOT+daW0CK
         QTEUhkw2E5RPCdgvvWdniYbazmYXhTGMixMI5AMcPRv5v9QVJNBmZvu8izUx55wU54YM
         dfLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106228; x=1798711028;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c1FsDvR4WTGUj7KbBjYT4Cz3KB90atirStxAveuBQbc=;
        b=ybFcI/jl8CeB/jgjaZFCfxzyuls0ef/eOdIZT+WarAXgJH2dHQVxA0fxWG6f2pIVPB
         3OKtLZuVNVS44448MOmdbISak5RBxNkxB5H8zs+HxCF2lCvWvWF1IMlQY0LcFTzAmpl8
         NP40NIu4NaXZkA59CSU9S4TAfVYVIwVQj0yCgslgy9rq5/gEK+7gRHwwkQmzzRyYf1Rz
         wNkYPSpg28DCuPhJkxEBGv5YjGQuwx1EeFu5ATvGTdy88BJi9Qo3DGmqAWnTgcNVlIAU
         zaNPxkWgf5pWC1WHTPdmd1BpcfiafjbqdnNAW6vlgaPWp0KiwASHd0zWf/z3HjoGPxaz
         Dz6g==
X-Gm-Message-State: AB4q+uGDl2hPfDjZkqqNEnLLDtRTiN2Uv9MnV/1+gdTQXNgvQrTKCpfA
	q6k1XrSCkSU20F8HyWAAsOOVU/4g7+ylTK91Vw6Tt1OOjVmis5Qt78Uo7mlL
X-Gm-Gg: AZFdTZcAq2PZMZ7gMDKSZG2XFHJv2IW9CZE8i8gnb6WWsOLQ+4F3TQGpFhiCbYbGeFp
	W6T6EV9WxcrxE+e/CMewTIq9+D1+VBeu/+uOVz4WMs94CeCOt3xoP7SXSvP4rfXFHIvAHXrcvo4
	P23V/2MXjcSUtp0BUALunJFXo7w8lipnBBFC7jCHFcToBHr5gsC52s3fRkVlXFpEazDhiA5ge5P
	VfA06EZnU9bAUMwOLgKxZojIILYZtUA3cIm6u3t6/SvkGxMpbeWd8X4+P7GZa+7wrJz0rs+9TmG
	ejHVqlcpS76Wo1CvPOpudEixwLxxtomaCxOu9oSp7YQKfoK/Oo9RBopv7cTcWnqXbMxV7vDsuc/
	TE9cD5wbLrqbbXUi+Q0SEYsDvdAljRbc9U/3u/iSWsDx/R1S4DwNPROMiRT6S6ftyQODZrVIR3Q
	Uxu8Y1AmU2MPTunOEsLL3toFJ8LDWAVpC7Z/WbRHNqAvV7JVWugbpyM/Cia9adNqIuhqsNxKAfz
	8CB8tajbXbQA2QOA91xUssnczlyFWo8dhQCerulH5bIwU2BkXI80rFDYm9/Hvg497y4tyX+orRB
	lFli9TqDRl9LnbzTuRDIyeHmnH6nrMleqZdn56+sFMJWHNJleiRlJdz4U1NJLVsQ
X-Received: by 2002:a05:620a:1a1b:b0:93c:6507:a6e2 with SMTP id af79cd13be357-9562ba341cemr1623095485a.65.1798106227837;
        Thu, 24 Dec 2026 01:57:07 -0800 (PST)
Received: from github.com ([145.132.83.33])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01cd18asm1290245485a.41.2026.12.24.01.57.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:57:07 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261224083732.3480622-1-kalpan.jani@mpiricsoftware.com>
References: <20261224083732.3480622-1-kalpan.jani@mpiricsoftware.com>
Subject: Re: [PATCH mptcp-next v10 0/2] mptcp: scheduler-controlled subflow
 avoidance
Message-ID: <ebfd7503-72b2-3528-e0e7-93263b2c5bba@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 24 Dec 2026 09:57:06 +0000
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

Hi Kalpan,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bbr(3) regression:sched-bidir(2) =
regression:sched-cpu-preempt regression:sched-loss regression:sched-mem-pre=
ssure regression:sched-rr regression:sched-serverlim(2) =
validation:sched-loss =E2=9A=A0=EF=B8=8F  (2 improvements, 134 new outliers=
 to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions=
/runs/51550316696

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/78a7e0fedc31
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1252973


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
