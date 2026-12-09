Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803446;
	b=J5RAK9b5Zw0sm84H7lgOrZwFvH8x5UTiY2CkShfi+GC1vgA2rQxW2zHBZE23Fc+jLSwN
	 hSa1jUowgJIoEkGjIdknVMXmWfYdZCwr5oQF6SPVKU1SWfWx8k0wAePGGE80sXtkMmvTQ
	 55aCzIn+jrL4iYzkXxf5ph/EhwOD7zkmTy/ft7Mx4etLPsFYc2/JKyUwtgv1c1NeUzxJo
	 hU9AsAklq8CQ0X9YqueBafdYmIR66HQC088m+8u54gn3FEYGNPosC7VFXxMgqPnobhc+S
	 3IG3P1NFrbmWx9uutsd+qRSGzYaSWOrO/RBS+DmD87lyWzCTO6UcjLrTjOURcmrx7LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=spWW2WLaVcDVZeQJ2S6K8Bw3dIhLdxCzBKtn0neCLe4=;
	b=zQwnR/0SrVJ0Vq3+myY9Y9GlVP4RlJVSkuEWFikhT5t90VgYXccOkWME06kIqMlZ/+Fi
	 Z0xNdq3vxXDRm6Bo++Va6n2+HzheNUFli+K/1zKbGf3QQ9VLae+EwOiIdaNafUp/AKF//
	 OTO6ETpVew07+QUVD4bPgH4Zbdl0jZUFu6COOG5mb5C9LoSfQQWijVLOlsdbP2WBqxbh3
	 5jGf+jf8Is/rkFl/bswGwdyoV0ogie5kAX4UAYO+8o/IJp5OqJES+2Q33PyfAFEav2v+T
	 PHU0RLGuEuWhnVjfle8yaSLaWBaA3+IBLOCGUIHmnfPUYEStagp5sV8UQIY3GTCYzsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViezVXdB;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2983606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 08:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2983606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViezVXdB
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8629ef48703so330838a34.3
        for <mptcp@lists.linux.dev>; Wed, 09 Dec 2026 00:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803444; x=1797408244; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=spWW2WLaVcDVZeQJ2S6K8Bw3dIhLdxCzBKtn0neCLe4=;
        b=ViezVXdBz9Dhazyf5/9BAC0WhqhTfBh9SsV/OlPMS6DuPfLxToY4uCYEuQxyoohbt/
         DH9/OiV7jnVx233OnKw6L1LEXKyF2cwzt0ZFrzvJbSLHTWkKXwSHZuLuQvP3GABW60s/
         QecFkVVyDC2DkesqiZLSSmzkZA9B1MTJIX+1xPkaUs756LOtFi6JiCVfArVKrDL33jVR
         Cw4talHu4n8/nLDEOxWrUlLZ8uswbFRukvfvDj7QTm8QSRu55Wv50kM2br6nd2yHLjIF
         U0CGNGDX4zrFfgTumvZQXxbMyqEVqptv20vhD7OEWvrAfVB5vccmrd6L/LRyq9IxeHP0
         gX0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803444; x=1797408244;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spWW2WLaVcDVZeQJ2S6K8Bw3dIhLdxCzBKtn0neCLe4=;
        b=ct6v7CsshQFFqgoECudBDO4I9O5U6gaNsih6sz36qQe3twrojKPeQYqf05KtAxeFLl
         NTJOzZZYYhoGgeEUyRdOS02ogBNuWCIegjbPeQEsEASUlQJC41UMias9+blhNcR+ikUM
         QRTNpE7ZAp47c+QRSDxjCZAaJqtmOzYEbpX+2WgerTdkfmRC164NvVOQ0/iWwtFRqUGM
         nga7V8w+qnDAPDLS46R4zcUH8NVzre3kTkkZTQRh9XORG68IRzknXdpjWzwkgN1DNvbJ
         x0fQaP4qeHRTiyiKgDuwXFay1uwydgAd9Axmvot5CSmYi36tIiGy5I4R3EStFaGR+nqm
         8c2g==
X-Gm-Message-State: APuU4Z+YG2tqiTO8NY4xZNfMwyqmhUibRm5prAb8z1exTqaG7ek+X5Ek
	QEW0tGMK3c16JgA4iHaWWVGFXWy6KSaddqOjYto/hbLN7TwoUJWBKQSoDh5b
X-Gm-Gg: AZFdTZdqmlakroBWqSNFcLPWMjzCQ9v9tEBlwgpfqQyB5W7VL0gTxGqZaWYsI1bDnjg
	5KNXb+BmuiZ8BOUNcaIBIrjL8EIgsxranEf2hj+6w33RwGuPtc6Y8Y7RdwTUQVbGqsAXpHtjV7S
	opdx44h5s4Z6cU62eOKFHVqSFL3a/IC/s04ltd0Azt/J7ksqO8l3ouWKPRm1iv+UBe/Uz/CntIL
	mYjVpscy5ymV6MULoZjU6INXTKubaBb/JoCqrB9h027/5aOhGB7J6PeKaWr4V99IF70Z1ZldGtl
	wt73eNVJ1xxJAFrX9WcZPcvZvpHwbPdI3Oo2pC5FCrRzZthKU5oVHYw4XhJhFCR3iQPcuxlmX6i
	e0qy9TeixfvZpN8AhSABT+tXFnjjiydfXIzhWr48zmgMAuLvYUviWOPS8EhxTMO7o3kHP+yZRtg
	WcP5by8hQY2lW6mCa3t/gQ+hZBY+QgY9tBKlpjwsnk2QiyttE5VEmpaPvs77S3VQtclqDbXvVG7
	yKk9etxbWY1M/Ye4GB1U0tqAuIqY1j/lKqMSJZpaEABzb/SbuEU18RJYnDs4zT9ofQ7V+JE5nk0
	hy9ye6th0mUeF/HUVPW20GIuKuhqw8CNbn2hCuWv
X-Received: by 2002:a05:6830:264b:b0:862:a48e:24d0 with SMTP id 46e09a7af769-8643c46d33amr1148856a34.24.1796803443569;
        Wed, 09 Dec 2026 00:04:03 -0800 (PST)
Received: from github.com ([40.74.209.48])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55e495sm1778047a34.2.2026.12.09.00.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:04:03 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <geliang@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next v13 00/10] mptcp: add MSG_ZEROCOPY support
Message-ID: <bd208e96-a677-6a4b-ec40-767af27b7b75@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 09 Dec 2026 08:04:02 +0000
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

- KVM Validation: normal (except selftest_mptcp_join): Unstable: 2 failed =
test(s): packetdrill_regressions selftest_msg_zerocopy =
=E2=9A=A0=EF=B8=8F=20
- KVM Validation: normal (only selftest_mptcp_join): =
Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): =
Unstable: 1 failed test(s): packetdrill_regressions =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Critical: no results from part(s) 1/4 - Unstable: =
regression:sched-bbr(5) regression:sched-loss(3) regression:sched-serverlim=
(2) regression:sched-weak-secondary validation:sched-loss =E2=9D=8C (1 =
improvements, 64 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/48250351826

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/937174dc164d
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1236613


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
