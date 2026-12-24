Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116196;
	b=cPq+TRAW+znA4lMG9tgsYkUEPO11whqIwVrgymWHniq6GOxlkP1+eGxbuu+2pmuvqbhf
	 LTgrESrpLh1nYYFV0bg4kes+i16YUwbByCA/rb8GaYMJLC9LSGnhWd7tqQuB8fI70uLrO
	 zekndUg9lFUZItAPkaK5cdu2t6YOrqh57j7U6Nw6cA9JSdjPrXCaH9f5ucp7E9LXkUx8p
	 7dmiTRi/zEiOD389gGUq3aDiyPKHn/5K1etf5VaknZiAGTRQQnLfMS9ysE70Pu7/DiKpZ
	 fcZk9FoszErBMwbiPsfmEMzivBcWsyqHLehGz3uYisNqRvJer0ykamK8B0aOcoC+/hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=gtvu5Fs46NnqnL5/rCZHQneLrAd96GXvP4ZqfqCyJC4=;
	b=EN0M3iZRzePhBV2SdRQk/YDWlfiOx5Egpt+ONhej9unzm4jWsHH1rosPGQwMUA6MHTre
	 KOnrPVqGa2/J/02Ah0omfgQARGWt79Xn5FgABXudCNwfcPoRqHxQubkRM8u1stqb62afx
	 e8wR5bemuJEAYa5BOtId6p0CIfF0+Ttr4qLMwqA+qrTw8dt5GYuMJz6P8VKuGkPWzzMkx
	 3A23lesxStF6G9bNoxiPJqfvS8NVMut3M12on+JAGSugjMNc9wUwzEru/aEAvlCWvMt1/
	 lq3ARn5MYgkc3YYlztJkjIVnny5/pEv6svXt3+widlzD+9MyJLsnX9Q0cuIZ9ztzS3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xi+EkApf;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645F9606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 12:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xi+EkApf
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7321702c4f9so1586268eaf.1
        for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 04:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798116195; x=1798720995; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gtvu5Fs46NnqnL5/rCZHQneLrAd96GXvP4ZqfqCyJC4=;
        b=Xi+EkApfVDuemGxJ7w+NpOzntgAK29wTpFyG9XCkuECtNTxFvS03O0i5XkygzqZREY
         nmXTdZOYJTAr7/TLfi8WVy4qEYlDyHlUPFuT2ZKe0Wkr84jj86DgI6jy6tzRkdqOlZDB
         eomeTTCN03qujc3whmbG2QzAvwgcbqHkfz3M7uCsluItMaMT08XvM/k+/U3aFF9n9Q2a
         t9cLwftOhTgR9CZw8To7lWy9EVemFbAeRv6GrKVTQHYnJQgPz4vY4YEBXUd4tf+FGya6
         pENmi6YhfpHMxLuOIpY4dPVppmseJxp+toW258NJnkQfWKOyCu30OG98nmn3kazrp+Mx
         ffQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798116195; x=1798720995;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtvu5Fs46NnqnL5/rCZHQneLrAd96GXvP4ZqfqCyJC4=;
        b=HaSbmZ5I3v8eV8s16j2g5Yav5oOvyfvW/n3kk2ZlmcLE9hIh9p48nO7aEcnZ77zpIJ
         av8+lDNlvXVNO/6vViSXmg/FjcMzWG1v1mKUx5vVBxkl1vx8g1+k0+T0mLtX0AeeiLe6
         s0SP0keRk48ERuBNQ/Fvsuh/yk9Bm23kuJw6XVy7czdallv9bXxfjpHpM9Y6+kXM3HGl
         9jXFfJ4dIZs1MdSwJYkWmdeLJsEMis9R1Hxw5gnVkc/mSrlRZnRIv/ZZi7zmKUea/3cy
         lAo7RyWTC6wx+KBOKpJejmqbajIzeOeIJ2N9ipzPRJY1pcP25l+pGQuQbQ+C+cw4t2fi
         l2TA==
X-Gm-Message-State: AB4q+uGbbi/pAamCstFq8uv2AS1U0fAwsc45uHWuQK5K7INMhxIvzYfW
	mf65PE7VDivf2CKXXujykYTQXr1cszWEWoBLpQl7JW8TNSAjo+HrH4gBPumm
X-Gm-Gg: AZFdTZfFnlkb+jQ47CSvXsyFvgjOjPjN/LDWXmrqAp8k+9cVhIfSpDmP0VnrS9PVs0C
	q/N8eW0pd5vWQBRgjq+/vfJ8n5tJQhSR5w3Mz24D7WS5aq79CfrVP3T43AfuXtaELxcQ0B5jkxd
	833DsKARdZEkRBPAc6HGct/9h5aSw56t52qkfBe2SwwdzdrQSHCtJTmfy4NFOdLIE36Zfq+YOgJ
	d/YyNXOs11PFuj++OBkoqSCKMMJh6llwZGR+fyh3QntDAwMvX3aq2g1YPQ4oZuoX9vUgOIGtXk2
	sUbiFM8hDIhBlYFvh7YaFD4jh8HXh6ww3WEZtx8JGLWXfYgMOlG/+A1DVXDdFgOig2P2gd48+zg
	rbOM7v0tgA+apYIbKxkwAH8jj9QAQwXolRwIcvE4tebwqcwhvcayLLaWDtWNrA0rFnC2rkxvgss
	Dvfu+fuNo2ioJp+EMq74pxJ+NpySrNP0+2JAECsCn4/qgACoq9LiYfDuR381GKgKBQpbFEZKkcV
	e88iM+uQ9tz2DgwO3ygXOAo9sD6CdB+XtU/Ge1w5Yj9K0ePXO3M6Dz/epVNAjZKtOFq228eRHUQ
	VIm8NYfSy1w3BxYllEw33e4pvHc4Dn1qebKvuiIDeq1WecUrP9Pc43ZDz5OO7MUU1Q==
X-Received: by 2002:a05:6820:16ac:b0:71a:de33:9235 with SMTP id 006d021491bc7-73ac6865f21mr5384756eaf.42.1798116195296;
        Thu, 24 Dec 2026 04:43:15 -0800 (PST)
Received: from github.com ([135.232.208.137])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm7622933a34.16.2026.12.24.04.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:43:14 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
References:
 <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
Subject: Re: [PATCH mptcp-net v9 00/19] mptcp: pm: userspace: properly deal
 with the ID0 case
Message-ID: <1474ab71-bfed-e729-2de0-51e05a660d7e@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 24 Dec 2026 12:43:13 +0000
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
- KVM Validation: debug (except selftest_mptcp_join): Unstable: 1 failed =
test(s): selftest_diag =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only =
selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only=
 bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only =
bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bbr =
regression:sched-bidir(4) regression:sched-loss regression:sched-mem-pressu=
re regression:sched-rr regression:sched-serverlim validation:sched-loss(2) =
=E2=9A=A0=EF=B8=8F  (6 improvements, 134 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/515760=
75897

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/132ff2dc27a5
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1253100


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
