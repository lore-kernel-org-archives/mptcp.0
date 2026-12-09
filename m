Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807066;
	b=SYyYb2VCSAg2YcQ+/O8DgVADFnTdpo/OLSQOVs7fSCprd6KxxBGGvDPmkejX5XvkPdw0
	 eXC9xZ3F1IH6rUyKEXPGTD5zepgNSXJfcouNG49osxYRS7Jdo6yfN6SyJLiLhbz6gGCOc
	 nNtS1oI0pEdauj2zAsNSZrWSo6N8KEj6MIssocpBS2wAw7BJop2y1fD6mw6yCI7pKcVWE
	 UekF75GhwEvrUJ4Xg4yuMbQ8Nl0zW1QxhNwIBA4PvlKY5LtzkuW4WJ+Fpt0b5ioFViCIq
	 g/TgC9MCu08fuMJADaXC16xpZ0lU/ksEMTvC1DPoiC7zvZDeoZbJPEVTFh4EK2B3TJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=Ar6i6qS0VBmEAy/Wmp1C8YRJPrIZT+3sCa0zr/8pkBQ=;
	b=JLmfYa9MFWnwVPu9k3vbyvaXfPwaYJl5/4+5zjtenT4jPPlSf3e/yMxurofDEgqzX8zc
	 X5Xk3L2bKP6CBPAwNlfwfgN+IQQPmg0eMTS7umdU4cT08qtSEH/5YpYIBVHtxI1JC/AvD
	 hIysHq8tFKOfqpotNi1fTIZIjOpUuePBOUsccyhMzd6CDGKLScQcKLyQ9oO7F18oTpTQW
	 0z/S7IFFSy6jlFBNa5wT4Iq14jXY9OogQfC/a8zrbqyh1snQida9y7kPQHM+hPyJqg/Du
	 eLIpfORqwh4D0QFdWx0+WhOLMuOZVKluDLrfwqMZ+LlXcGt6psEa8gbS8n5UNZNHHSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7TRh5Ds;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346D4606A32F
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346D4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7TRh5Ds
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93a40a9a01aso227346285a.0
        for <mptcp@lists.linux.dev>; Wed, 09 Dec 2026 01:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807065; x=1797411865; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ar6i6qS0VBmEAy/Wmp1C8YRJPrIZT+3sCa0zr/8pkBQ=;
        b=y7TRh5Ds9a99xVoqGLWITNv88TCubIszT/zIstJT9lO39qM61cHiG4EIRE2HnSQwRs
         Jfu7qp21HvrX1NJrueVYzAH/6fuwXnRUhBbx2u/sewZR87Ck00VV3BbLLBJWOIsqtmFp
         /Wi8g2uSFfxVjmYP46c9ETEBopuGx8/czTJLzFTwiNceLXVtuhQcRy5z6gbbioFCZeI0
         3mXdF8YGm1YKvtFQ6U0+bux+21BjeSgb0Q6WWq3OhUOQSdDnkklNlk7chHXc9mwA2Uj1
         x2yDKrJQSFGFu3W2wHZmqL6dF09CMzxbYxvw8koJTxkinPS3zlS92+TEe80bZMxecV2I
         OE+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807065; x=1797411865;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ar6i6qS0VBmEAy/Wmp1C8YRJPrIZT+3sCa0zr/8pkBQ=;
        b=VoR1Gbk2OV4mpHQ/S4b77reHFmo4id5WvuWNQmvVjnXX6pmlb6KBumRdQ+zGJU9ttv
         iSclr+cyBwY9aXmHJLcO72U4I4C8a6jRmWiaXOB85MrUeVUI+dAxldNgtSXfqx6ehH6Z
         iTbhbVrWTs7KMiRpZWQ3gjC49MAaY6xUbED8xBC3K0Zd10keLBUyTACgjtPLhl2gH/d2
         ril/EyJKpNnDHjrW+lFj3m8rS9PoU1OfLpQ9I5Kr5kgacGKsh3SMzqNK8umn3ZIG1E9H
         zfl7Jn+3we0skZYsq+NfJdqmw0E5YgkC12me/LlGlwjiiXduM6qCTWkY8EEU7GKlF7nc
         /XGg==
X-Gm-Message-State: APuU4Z85wxK9MaYNARkfZ6Nb2IcyMUurOUKoGMxintkxkM2HCTCjSYUU
	Ksi/7BMUpd2PTkUOL5WZ8TvBUDAMXcfzUKXUXRcJfTAELMYBnA3kIG0=
X-Gm-Gg: AZFdTZfee5zmnsFw9i7k7UX3zDpS97Mq6J0/B6ZMUfM4ABSsmd5mtL+S3Zqyd6P3BkT
	p1gmFaMc9Lio8eTLRdHxzCfOEomn+8uyfqjdvcVHGRC/VlkMrTLTQa5xk1ZEc8HED/rBg9hA4RM
	upUOw8eUULDBii+2sdJMsZ8IUGdThmJh0dCXjWZ/3TuOMg4zF4gGrQPbG/5XkMrLqI48LhZUP0s
	90StB9L1C8wiS6hWNHAAhRTH8tLfS5c8x8MEY6YjqQHTwkRNihyBNfpET5asybYFcWzOm5q1LUY
	iIUc5KX+u0pZMYyzFpsQwpWDEjlpIGKto1NpSHs/mX7BsuiAPWHaGtbTtPVzIeOuz6z791lfonV
	BwJOp6KH2LeaaDO5E6PF7wfSyGCgs0dOEenOUh/qOsl+wFghMCJpXUiodlR/dKFW9IrFHGIKYYO
	ivzme3lagpXD9qe39pGXpC/wAOl/Oym9nEz0ZtDlWMTAX3Pd74ztPpz5FgYWkXHzsLqagC0sPSI
	L7aRzNJJN60470Mp6O11FNNHtMGkJTm2jcuSGzTvI4FssQeZNlpZ77h5KM5nlVLYrUQL4io4nae
	V2HrjHcEjg84SoO0smJFvNiZmX8u7yIFVCNca3FucorACn/bth0rPjyFd0/nVxET
X-Received: by 2002:a05:620a:2727:b0:93f:eed:ea4f with SMTP id af79cd13be357-94ac2e917ecmr323587785a.41.1796807064853;
        Wed, 09 Dec 2026 01:04:24 -0800 (PST)
Received: from github.com ([68.220.155.133])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4448cc1sm130535185a.31.2026.12.09.01.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:04:24 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Yuanhe Shu <xiangzao@linux.alibaba.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261209075124.1872326-1-xiangzao@linux.alibaba.com>
References: <20261209075124.1872326-1-xiangzao@linux.alibaba.com>
Subject: Re: [PATCH mptcp-next] selftests: mptcp: sockopt: mask ECN bits
 when comparing IP_TOS
Message-ID: <04fc7c90-c364-dc5a-931d-79cfaa37cfea@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 09 Dec 2026 09:04:23 +0000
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

Hi Yuanhe,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Unstable: 1 failed =
test(s): selftest_diag =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only =
selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only=
 bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only =
bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baselin=
e(6) regression:sched-cpu-preempt(2) regression:sched-loss(4) =
regression:sched-mem-pressure regression:sched-rmem(4) =
regression:sched-weak-secondary(3) =E2=9A=A0=EF=B8=8F  (1 improvements, 86 =
new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-=
next/actions/runs/48259311013

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/0363d495ad=
56
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1236664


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
