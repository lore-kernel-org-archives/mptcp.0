Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824772;
	b=0+I/TmmZ/+0qUMEtwgeTwD98mMEfriLw5mXPRtE+vH/dEW13PL2RIK8ur/qtyd+xeiaB
	 PDzKQdtM5l9Eaeo9Vq+QD9uFG7+78dDgF1ai5pX83qDAAqXbrWZ1YCEKzcDHgqIcw5i9b
	 QMbPUj0eDOMwy9+Wp5Zu9BxaGzFOPm7OfcsqULEsPmicJ5xsH2vuQECxU9L/sszX+0SG2
	 vLzkyhKwltE44igngH0KcTnJSmJLxDcgAktSabpR/J6g7ZZRqW8qSCRzv1Qm2ovzOtO+Q
	 /ZeRQ9n4naPe57UjGgSWweJi7ETp1KqARfP1eNIXht7GZ+ywgdQSZrcqjGp8lBjZGqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=iZ/JKTQ0xORRZr+X1wWueIKCmHbi31pfxND8tznuWU4=;
	b=RxfiZZ2CQGgWjaqtVT3PAkylGGZ9Xu1aBCfqEuP2ZHIjB1bS267xXdCIgIGUMP8keahO
	 3iqAzzwiltWGsQ2W42xoBoMeppcSMn3mMKQo5A0b4U5FeeUmpz4AErr1BC+nbFYLM9tm2
	 SPo1D4S4oZ7CjFuMbJbAnPBrE5IFGB0aPjoyDF+42flmrtoG6RXGrVn1MGb9CXMdb8NDq
	 Vb7N5LNXLinSsVXmPQqLaU9dI4K676e+Iz204DQCZdoRbbp4HuqphokAxNxWiKRm8ewaG
	 mUz9PoZlA+c9lYvPVVpGP5D7VD9z/UyEAOcnzfTR/G48nVQ5ycGXsyTmEIot1O3843g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+TUoVNe;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468EB606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 03:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+TUoVNe
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-866154e7ca4so1666139a34.0
        for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 19:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797824771; x=1798429571; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iZ/JKTQ0xORRZr+X1wWueIKCmHbi31pfxND8tznuWU4=;
        b=E+TUoVNeeYZybeb/zlYlIdlZc29Bk/PbLE0ZXy1Cg7/sjcn5PbT3iGHFr4JwKmtYh3
         r5CN+Ec7xXLxDeAvfuKFJ5KpkdwoAOpFpdC3uw4nsLMFtWe5SUiwvy9k1B/A05tAXPsX
         szNMnKUqvy/+8wzKMzJly4KZ+gxDIHjzem1kJjdn8HMrDaoSO44ugkRDqE3+jnwESgdc
         Ypw+b9bIJPFpEwUbP+BLIe9KZu89GQPx4Oq/mdwH/2Xw4hWw24T8I8AwesabUvyptzXz
         qg/bAGhYm9Oz2dGZPM2EcI61yGo3lAdXspwzIqv/rCHIUwY/YOTZw/3dIUIeLNzx98x9
         WXVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824771; x=1798429571;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZ/JKTQ0xORRZr+X1wWueIKCmHbi31pfxND8tznuWU4=;
        b=Iv0dRc6+i0F8c0sYfge6liGdU8ieqqyS6l7Yc7nmGcafIdNGMdSb6eJ+fwoZTsFzqd
         Et49cYOyWYQNAnlDixP9dCTuPpk2XiegCEhQS53RFgqW1HhHMpv4MdxQ6dpeE6ptUN5N
         faTh2MOFGiukgUcn/nr9tSlWyv8BHVmKjMjDABcZY+TEglaRLzq+I64afzk9/iNeSC5x
         poWvs6zq/CboOItaccSjGm0upfVuea/0mLarVLLVbKAkTNsAAUAEzUMf/0x675tW7ihv
         e5SVd+MU63KfQOYO3rB1ByiYcdHy4xzmywU8tdxSRbk2NSHT1QT6eUQop29p5MNZdmmj
         p2Kw==
X-Gm-Message-State: AB4q+uEDgYv9eJWSB9ZDkUMnFGfGmbkehDPc5HNdYrHAKG+hVhjzP5TN
	5cKsCzXd77XCZyB6YBWBTI5vR+WPhYoDQIsyu9RjrLYiTgw+RjgGPJ3BENnVJVw=
X-Gm-Gg: AZFdTZfu14I81RcGoXvaFkUhCvXDkrB7Yr7t+WA3wZSGrWcVGU8Wbyvwb5iJM5BaY1S
	8gKclyLQ1DeFnsre1nB//xwCp9rAjjtZPIYUxMmV5y0L8TFGJ+DZnucbihWvFZj+xVzCqPNwQEq
	s/rCUCmEgMsY+E0hESZ4VhKCm3l7xvnCjLkiliwuHruEmx+Wj0L/vylefsSXIN4hjbb445rIxmH
	SEoGn5b/Ghi5Jl41N0h4k1kYYKVM7jV7mDOJSQFfLx1X6kexm80wl+cfB1kCGxY1qadXO7b8vnK
	LuyQGibU6chuq2LAne6fLvD2LQFvV7pRTRhFNvXNmpolKidyQcI0Iyc29XtDk0Q2X5V1u4v5+IC
	L9eyz+mQGK8al8YiGSWhKEht4nEpDmw4KWZbWCxCK+QkmCX1RNegGzA973sXQSA4578kvgBW6DI
	98WTWHbre2zNR8Fb14HhTv+ymim5dr15EggBuLJ/xRzFdS+s3pT1dqS9jusVhgZKzuyn5uKVH/4
	oi+s0rWkajNicJNfYx9aSHOvAOY2d7sSfp0mOFubSVhj+bdTMlUGAf90LUpcu6PqbdFFwQRmXwo
	ptRMY0R27Ehww0jMo/IqfttjfznqrE4yXBIzkeMGeAhdcKNllDJhRoUSmcuLsxvwUQ==
X-Received: by 2002:a05:6830:680f:b0:81b:864b:7f02 with SMTP id 46e09a7af769-8664e538c49mr4573243a34.2.1797824771132;
        Sun, 20 Dec 2026 19:46:11 -0800 (PST)
Received: from github.com ([172.134.242.175])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86666d21a8bsm2463937a34.16.2026.12.20.19.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:46:10 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1797818330.git.tanggeliang@kylinos.cn>
References: <cover.1797818330.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next v18 0/7] mptcp: add MSG_ZEROCOPY support
Message-ID: <fd7222dd-4558-6aef-1763-c4a93671f66e@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 03:46:09 +0000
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

- KVM Validation: normal (except selftest_mptcp_join): Unstable: 1 failed =
test(s): packetdrill_regressions =E2=9A=A0=EF=B8=8F=20
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Unstable: 1 failed =
test(s): packetdrill_regressions =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-clientlim(2) regression:sched-cpu-preemp=
t regression:sched-rr(2) validation:sched-loss =E2=9A=A0=EF=B8=8F  (3 =
improvements, 137 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/50714801560

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/dcd38df8d249
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1249776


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
