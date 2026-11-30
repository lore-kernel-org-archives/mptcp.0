Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013076;
	b=jOf2coBEXeGE8I9i3wg4z6ohuE/UL/VnKCwr4D/yOigZAuT8SferkpC2T6CIDgFQ8xRJ
	 uxfTnFv9ze/oUc7kRMLKmJ/AHevXRlOBAVqBe7+5+eiVxe+5PZMOvuBGKjnBPVrUwUga0
	 FJjqw1lDypcWN6H/2WZipiNHrIq2StRCxx1sLUIca4YAjzz7r3U8Cy91/6l6o2upYwtFU
	 Xkgm+nurfIRFgUcrkIXNVVAOmKT+8fX/bxOq/c3r7m7aaP39SWScucF8tKvU+yH583uEr
	 1OiDEd55xvgAonu4MDMNk2XWRhwwpglM7PeQVFEtOwAaM4cG9gPQEYvDHjlKLsM6B4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=VrXy4vnFpVb3v01C/v29gGokRjVqZsEHlKj+ZHx0YZc=;
	b=FGTcqrkTYQ1+BwMjD8uAt6aV5bGdry+GPY4VL3zz/8cqxQaxdCkrBz9SMHmFxhgKGvqD
	 m2pz5Oc1LHkqv5kb2Im+RVEe8HXzJi8x6DOJDS9gEsjl5gbp/+798DW8D2Qb2nJsb+eIG
	 JWrR22c2Jfnng6PgCVm7zHCZ5B6X7WzHPz08BopDdy5xKmCudb+SfYkmG9eBKCgAHQOdz
	 N++VChFGAUj1z3drr8NhtxA58E6YTtvAB0a/RDzXQ0bdslVr7aKNlnYxLQfDKHDF3Hq1c
	 vdFrRdTwfZDf9Xc9FJ/VAPT1uTLcIm9DMhtgj2yl5YNUptMKWXFPNMzFE2Vtg6N5pKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4Viup6L;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF92606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 04:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF92606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4Viup6L
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93f22a8515eso860363285a.2
        for <mptcp@lists.linux.dev>; Sun, 29 Nov 2026 20:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796013075; x=1796617875; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VrXy4vnFpVb3v01C/v29gGokRjVqZsEHlKj+ZHx0YZc=;
        b=E4Viup6LPtcqXbY2+sCAlxKxOiH1ZwDYd1O4U/OKvHA6KqjXBw/U7OwI978ehaihpM
         o+N7uvZ9q8cS8pXnEciGXjtItey187+yrV1NROdv1d08LyXirlrniLugLzL9MZau9uO1
         rE261ljYv+01z/F0od/nKlXNAYVp42U/kuP0p95b9dJF8mBb+BkbwP8t0Lw+PGpjI2Yh
         0541M1FaQ9vFiG8cFS4BR17O7yCaz2FnNl+554BCcQIdQJV+lSnwCL6ZFKossnKL6XX0
         l8Zvzgi0hOlYsZkLNgEAbcNpdAzgksRD0Iyi7M7JK+Z1vzJbT58f6DZDeQSGFGLrc4X5
         /hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013075; x=1796617875;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VrXy4vnFpVb3v01C/v29gGokRjVqZsEHlKj+ZHx0YZc=;
        b=h3btNktb3hl0YMQ9Y/IxeNE+eKveZoYwyN7KOalAqNZeXkxAWV1ylDIKKpMbwr38Nt
         mp/KIJATh8BC9WNLf3yVUnUJnXW0UHtZ4pikxzgTw2han6q7S44zI/A8lqScp98ohKJh
         RnsVrKK1UDG9Apj+PFPg0POG8zLAmeHOsXnKtMsWV6Jn/ppuYklZ+auFMwzr/tW/ogR/
         AQm4jzIVU27lhucJ87aX4UU57gk2M8Seg41ZZqxBSGzripYCAYXq5zGs37W4A8G1xvmy
         CLOh+9qSTE3d73cWNuF6dU+BBsAlw7ELCc9TvGRRLFb8d+8vyiezakI6aAooaoBy8Ojw
         NA5w==
X-Gm-Message-State: APuU4Z/nukfKNkLDvg/Y8gDyEgO3erBwRj4LqOzOMp/zhkBrXtMxq2/m
	cEnsXSrJpOQ9UK9gZ6jqfMuyQmfLQ9c1vjIS24f5++0FE5mV5mrLQf81w12ks/M=
X-Gm-Gg: AZFdTZcxY4qz2caAGE881hnbKKRAlM6FC90mbvEMC2KJMYk6JiQTqAMHgJZDCw3SXw2
	Ke+JQp3mtpasHQpSF/1p90HObVr1vBFex8daFXUBJ8j6JCQ++Si3liP8K+DF6sU+m90xj/aBOjO
	LD4f1vyJH3LxDr23eHgp4BfCdpq0HbqE30w7aApRtUPwbsY4yPkgsi8gjOiL4EYpbvcCBID3bui
	/LuwnWHqfhvGZ4frOsDlswqGwZOhxZK9y75V8j1Q8L6EN24QQIw4+mmKVU+EnQhNT2QlAY25UNy
	zFMShDFeFZTuNL2cD4P5UB9AdNjXp+RBdRwmVEDsqdy2dNUAhmL9WSdGvdTesUNggwSblbpHAsx
	7vZVss65Dgg28vYysqFnMxoeat5TSZ6Frb/9gdAo6PzlDT+Fj1i5MCcBmJ/zIwbXPZTOjpWv+7L
	Om6tzI40OnarBK+tUR/zOWF8BofF74X46lE2pP0q04X++QGUE05nHjKBYJDcSQTRihkqQ8Dr2x+
	5lJNg3zs+nf6BaUGIjFcZRYXOVBZjej858MpobrUhJf93IHUT4bn+WObJHEtTgzQloT8isp7suI
	eD8kbbCPUsWJtX/+gFF2t1M75o6Vug1eaiCzFjmpSKDdelMc8n31O0sfTmqFfX0Tcw==
X-Received: by 2002:a05:620a:1992:b0:949:743e:9149 with SMTP id af79cd13be357-949ba8239bdmr6079273685a.6.1796013074995;
        Sun, 29 Nov 2026 20:31:14 -0800 (PST)
Received: from github.com ([172.174.166.192])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3ba04bsm2482232485a.24.2026.11.29.20.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:31:14 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1796008859.git.tanggeliang@kylinos.cn>
References: <cover.1796008859.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-net v5 0/4] mptcp: fixes for SIOCINQ
Message-ID: <efc44310-9608-bf0b-6da2-01546e80599d@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 04:31:14 +0000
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
- Perf: Unstable: 1 failed test(s): regression:sched-serverlim =
=E2=9A=A0=EF=B8=8F  (1 improvements, 21 new outliers to review) | Unstable:=
 2 failed test(s): regression:sched-bbr(4) validation:sched-loss =
=E2=9A=A0=EF=B8=8F  (7 new outliers to review) | Success! =E2=9C=85 (10 new=
 outliers to review) | Success! =E2=9C=85 (15 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/463490=
98235

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/a91aeee9eed3
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1226213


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
