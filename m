Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361863;
	b=N63rsI9yitFwMDjzuX5gS+pTVxWb4XYNb/F6AwJW2wGm8Amp+sS6q8aDKRJIu6oWRwab
	 8f/HXUTsu34d7M/ChYhL9CQqaa2QEXdqKgmg+Vfbdx2AqTgZd+K+JFKZROEJzuNwNkioZ
	 xHWORcHdRQvq2hRhhn+0cQrcljls+q9HLbdcZ0LJXO8Hbh4R2Za+RyLNNAw/PKLqUI8N6
	 rQQYLu5jULPcfICjTSS4hBEt41/lget49xKduAUMmEK3EvTjiUZZp9r6GeS6I+BbiCG+g
	 3SknLY279vRIV0PhVBOvAKIyK3RiBYYzWF0haIvljO2ariWRmzPz+gA2kqDUbsvrdOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=x094dx3rtbhJr7bekX9OV9YB0IxltrBSBBCkGPblHKs=;
	b=0CZfYdioBAPvAqXKgkF4+uO/cX6ZDlXMCqy9LY1lMQBmTvOwl/yWaPvL8dNn2PKSBGKJ
	 Y760snDYOVUE8/4F6LfGT6cq3qUzA1IxQ0wMr/cHga2Rulu3gMYWa1d9oUPID6AsRN/O5
	 Dl5H3u3O5d+pntNM6P/GLYstzMOHTEH9ULFZ3d8lVT6b4X0Fz9O8BBflGLbAdTMX1vDlU
	 jpIcYrmsvxSrC1IolPerF2GNUOZODsZgyns1RibBG+DVlV8EHCnuS3z3aZ76DF+nP1Zct
	 iUzhQrZtPkWl4Cq1brPki4HcSD8P5AfqBuCLPTQtzAH81wYD7O8131mUHn+tQqZGtAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxxGpV5v;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FFD606A31D
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 19:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19FFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxxGpV5v
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so591654a12.1
        for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 11:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361862; x=1797966662; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x094dx3rtbhJr7bekX9OV9YB0IxltrBSBBCkGPblHKs=;
        b=HxxGpV5vuu24IqIixqtXUww4zYHGKJR+LAFgWS1dFBvZrVnwDkdCy3b4/u1YjOELaL
         zuhnrlLklfXCEKc0T9RrsxtQChZRlsJg54TONTIqaWHWwqdlxrQeBMJDFJV3Hebhj80S
         SSMQUQZVZPE//oTeZUrYChoMtkmAPJFFILnajeVLfuWIgLWi7hMvib4qWKaVHaa5etRl
         hGERrNlBpSQI2B59xq499Z0+OLc87tAS6rOpSGffwuDmjGImCfQsKl/E7yxPzYlW97et
         xFl4LuebIdaQWEFrjkXRlG+cax29C+wX42XMxuIJqgDC4ft/fGlhjrXMbIpU1/I/70ty
         5djQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361862; x=1797966662;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x094dx3rtbhJr7bekX9OV9YB0IxltrBSBBCkGPblHKs=;
        b=V+J7Uva5XOZM/bOcI4yRyAg9sE87hUw7P0W+U5slaf4c9hrkWLjZQ2LbXQ7b5ko0Fx
         ojj/WDAfygS3tdZandtJA47y+Vb4vudTNryWTKWTnXD7yiqpWyB1jUFQdpeGYMd6XGnd
         N2PiYsNF5exKaH+srBng8zlVkHchMktetlqf3My2xjMiWGwLEh7fUjDPoNFrROQnRw3c
         7nGDqVDzuYIhhMdekKxot6eA3Fad0+wCXe5lEclOKSn7MVp0kKoqUFz0t4hBLInhbFfC
         Ijm2FXgz5Ihb9ZT/9vRS2ro32mOf427yKJUGfiAz0rhUf9LgNfBfUuEz2kvBDGdtE9Le
         10hA==
X-Gm-Message-State: AB4q+uFXmwhk2QlHjSB/M5h+puNso9Jw9Aeu5iE6mK5iCGUGjb0hvPhy
	IeRTS+giTnt1bzDfQfLA3S19fKi36MPqH3BXwIi572OGXBHBfHLksq59P6GS
X-Gm-Gg: AZFdTZdlHBUnsV1ZCDJ4siAG+Xm+DpFuyWvk/V6kvajsYE2T+kJjDysxeEZWIgqCHDo
	X5VRwqkQfDVwGhIBh4ESPWaSFirl1E6hiIlvKsKh635/OLvWL0onnRIuGXAx/l3oBuNq1n6WQmd
	EP8pqsvpyCHr1SR+lqIVni/JXS8b2vSQ8g/3A6ivlqLZ7ma2z4qfzya5h6VFJ9wx0il/k1EjBbW
	IA+MQzK3GZ4iqEKxdbMhsYqQOWZyHjsX0ZRVxdk94UOo0vOx7hKkj3cixSvtrhhl/YQ42we7Aei
	SIiOLhA46dOO/EUMidElIJr4nH2mk7wC+H/aDa1+rZv0VfNBx4ATISqO8wggPLexSYjJ3GJMdHu
	omj7bXlTqyFMx1FTdmk6DG/X683f0sTADOMVQAn4D8GbMUIrYh305KBK5Fpdy0H8It/Qc3nPh26
	cMXK4Y0KPV/mB6IlEjn59QgWeyW4ohSRUYOhORnkF4p3mDz0HY86IeLU17CDi8VCex99k8srHJ+
	Os7xaLfhwEXVxDMHGjHKbJyUyNvuj5orhkgPXoEzUjdhTYOkkmOj7I1BgXUYcudld0QmKphSz/I
	Ro0X2f90lr10M+/egMHR493KEALv5WAFhyqfqL9BfGZoYaAzZfdzj+MlndnB4BX7LY6PTrBSwBc
	R8qNYHD5xW1IWAsqukKNKPGAMQznqudKbhwv9Asg=
X-Received: by 2002:a17:902:d549:b0:2f0:4dea:d2b9 with SMTP id d9443c01a7336-2f51f293b8emr2139545ad.28.1797361862148;
        Tue, 15 Dec 2026 11:11:02 -0800 (PST)
Received: from github.com (ec2-3-42-157-131.us-west-2.compute.amazonaws.com. [3.42.157.131])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba0d91sm27230035ad.53.2026.12.15.11.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:11:01 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org>
References: <20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org>
Subject: Re: [PATCH mptcp-next v3 0/5] mptcp: reset fully_estab after
 fallback & reject MPJ earlier
Message-ID: <b5b12f29-3f94-d484-829a-ae48f393cdbf@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 19:11:01 +0000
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

Hi Matthieu,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline(2) regression:sched-bidir(2) =
regression:sched-clientlim regression:sched-loss(2) regression:sched-rmem =
regression:sched-serverlim =E2=9A=A0=EF=B8=8F  (2 improvements, 91 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/49614554555

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/6569c0796a=
56
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1244537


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
