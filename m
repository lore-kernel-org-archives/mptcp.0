Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882204;
	b=k6Igh/0HERKFniWjrmGvXZU2oMHuLdS0nO+7UE3FAtPWOPL+4821udI5mijvS2lkW4jW
	 JH614PGMgtATA07dfXPZBKw+pmuYFt8i+lT6wtiGXbGic+rsUcY2kYrRZ1PUzU4xgV6le
	 tx5SxnNPadQLuDhBxvACojIEPu5XmG58Fjw0Vl71Z0RHxoSSuOGXvqf9mIAXdjpozVpgO
	 iv+YhOKYseFr0iWygajtydRfzqshAqMjvvqO82zxpyOtPKJ6IxC7/J1WwPPumNeYPxeRb
	 mj9qzlAA5+Yw3a+jgap8bn/7stGOd1iyDguy/lSBn1PSGQwcfYfwEJQdtcMm2M+QiQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=MpQBOJtBfDYaP/siKfBdZimK9iUk750bYB92do5SOQk=;
	b=p2FKDKmczcZDaMXJXo/GVj/cwOMdmvh6s4Hc+LP025Ktr+b+zYfnUDMhttkd6w9jysIU
	 M090T6M32QWSYOyHK++txERZ5nXN0AEDrpKQfnqZY+Xx8YfrLMzDdb/oKBnUlOQ/2A5DT
	 J2PH+Q9VWIn4pVZzLoa/hH5jhZg3qFEJK5j5Z064XplJXBcT0SwgCbM/agGGoSVTjtQmJ
	 rT/gUk6VAtxZF1CxJiLRuBJTr2kQ9rS8C03e2t78m+06aEXCrrZfl1vNikTZctgKNpGkq
	 jZEMoGebcGYN6g5G2S8kCmj5HGp4PQtcqW/co3ic//uqTk/jGTa+SNZBUwoJKVaCBbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8PXyKS0;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816F9606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 19:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8PXyKS0
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aad6102a7so417345eec.1
        for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882204; x=1798487004; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MpQBOJtBfDYaP/siKfBdZimK9iUk750bYB92do5SOQk=;
        b=F8PXyKS0H56dpjfGKwwr68LtT2F3iGxH5wd4pFXb4KAN4yOt2QYhz3aMYWMY+Vvq1e
         SxcspYvsi7y8+94TDC5x9A4lhQ+XuvwuRIFFZjgLGN3AHg9ATDONrb8Sh6r4iXGluI3Y
         9lygOADYCCaMD8/HGtuTQxL1Po7X9sepvLPHX2HXRR+T2itKPCWlMo9L8YTx/8nu+HDA
         1SyvfGcTzSQRg74UcrtK0/CUMypvNoHjG2PR3pOMVFMguBGkeAZP6hIc3Qcgbrf64T/8
         ONqc65P3Hvv37gFhkuG5YFdkqcaBY+H+ES4EhDFW8GPoTnX6eeMTUg+TaaWGOHNHoZpk
         aR0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882204; x=1798487004;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MpQBOJtBfDYaP/siKfBdZimK9iUk750bYB92do5SOQk=;
        b=QojDKLXlbMbkGFeyNQhI6gEZNsySl7VEyMueVz+LiVsa58pLoF3n4gfbSfc7d54EqT
         AOa4dYUqsqXaC1FmpP2gjqZZNPVgSF7JqqW3SoF3KY7Noz5hcmJC516vJSxZVdnNWiYm
         T8IAMhwTsMYXcj3HKtlNs87RR4c3IAnxOmnpYU8gnfGrs/95sU0GaSHFGlNvHn21OZwc
         TyOjn1ii8zpF94oNLZfzMi3l5Qm3QT1UvI19feSJqNiqW20n4kUOpct/6CaHmciG6ZEP
         mPrg2cZnSFaclP5TqKdw/8VcalkPQW2iYm9e2UD1ZYQn9Z1IDkVOMCE+6s7Fi1i+qOuQ
         i2+g==
X-Gm-Message-State: AB4q+uHZROknXLtQeg2ukCTzstiwESGeYVQuDD5ZVHsmCFRDz5uyWZVe
	MWnRaRkEzUwT5pJpY5zj+xn8e3RIvaITUFoGs8R/TNOByGTklT5uIFI=
X-Gm-Gg: AZFdTZfebJL1eKlZzSnpo7QJ+72TugXRNoXzJX7tr/EoRj/90nGDbBBERhkUDGZDiwi
	kBdL8y0G+u/1xqhljPtKHQzENwTWLapqS+FE+X1RRdYBrL/B4eUVXbjqAbJjvGQikeiukHW9188
	x223eOwq9cd6OU5ThuowTXAQ/kdhuaZS1Bi2WEXtGHvS6MI8+4PULSOeC9xcSvDe2JJ6ip8Ax08
	X8aJezebHcl7JCf86pwBCVaGytnpJiawmK5lve8teF79ihXiVsSWRrTljdu9e6RJDH4pi+Fqsc/
	kzvuNiLKVd4bIqMu9w/wqV+dw4ozeWz1Bd64H0oFJu4M57TqiyyG9BnWPjd/UCuZU8nAKpgxb9l
	iiMejD9yuu2KLzwzon9WY49yO8Pr4LZrU7M6ZbIzHNRiJXl9kJ464HtmRlwJ0sB+uLvjgt5R3G8
	3s/7CzK/9AS/42Smj6iBRBJUNbZMZEUNmAIMI0UqOC+r8h9GCtmduvD5/Qq+dMKsQ770aRCVgcj
	47Gn/SPZ+cHt08OJDkaeolw1Ej6XOgCbdAVtIzlWV2iuvMzAYMTWZMuJGUeVQcnC4YtQXgSAsJD
	t5bk77ODiyiSXxIEvI8oTwDInuTB0xHhjGi2+JO3A5tGXqxLaavnTgK+LuUPndtXH4vuXwdx8yK
	uH7lfshPB
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr1008994eec.7.1797882203302;
        Mon, 21 Dec 2026 11:43:23 -0800 (PST)
Received: from github.com ([20.169.117.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm26612553eec.27.2026.12.21.11.43.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:43:22 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
References: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
Subject: Re: [PATCH mptcp-net mptcp-next v6 0/8] mptcp: reset fully_estab
 after fallback & reject MPJ earlier
Message-ID: <880b7984-98d3-7b3f-ae85-ea261c7689c0@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 19:43:22 +0000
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
- Perf: Unstable: regression:sched-baseline regression:sched-bidir(5) =
regression:sched-clientlim regression:sched-cpu-preempt(2) =
regression:sched-loss(6) regression:sched-rr regression:sched-weak-secondar=
y validation:sched-loss validation:sched-rmem =E2=9A=A0=EF=B8=8F  (1 =
improvements, 113 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/50873739150

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/39f048cf8faf
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1250574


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
