Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890951;
	b=gxPfl+wxbIgLeeluqifwmSPNkjlFfmufORaI55aRp/302BK/aHXDUlN7tkZ8ZmmgVyqM
	 tCX2qcyULAiS/s1bHtFvYfrV8oVtDX9gQVRRYo4GKGbJQan4nGy7ac0HOuQPOjjGbGiUf
	 0bmU0vNuF1XRvNK2tLqQ6soGifolhf0QWL2c9bRD3GlgkRfn8lVMzfhbqLX+4LfI5grIh
	 0yhh9IOBKIfKunhc31vjn8K+TngOCSUDGA+G+xMpiygTx6X5rp+ptXUC6HY95gA0HSVKU
	 ZMKDcXOeUpcIFd0q+WqvzmuFKVhSEVCd2L8u0JVGdOwpgZq4Xc9pxlWEGWAn21x9DVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=yG61yFvatABPQgZ5tWILSXH/ApMeO+w0n317XkNE4fY=;
	b=f++T1j+pW8xp9BTM9RHrwrTS0VZjbNsC7XHvJbBGYMXS//atynVVhSFuWIPzOAp0okH5
	 7FZ0pZ5ziYgZFxe+HVWkKnQrPD/xGLCJWSZZ8BLAVzHHm7xbdexTfoYn18nXu+j4GKi7w
	 dI8AK3d1vblY6M4P9H8QqXO1FFMi8RjMJbIlYsAlVfjxWXusdwLe/yOesZH+evHtOjEaq
	 LxFrmvicwSPKlGkL5vCO1z7I+xYlF702kw87q6XdeZfWyvwcB9RPotmKjt0Gv6DgoKoPC
	 cRDUscms7B3aLrsSLnva+7PmcYp7jAgnsN33EdO5M7fG+s6F5CqWk62csXZL+g7eKdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lcXtT8E6;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4596F606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 22:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4596F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lcXtT8E6
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab8092b33so299221eec.1
        for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 14:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890950; x=1798495750; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yG61yFvatABPQgZ5tWILSXH/ApMeO+w0n317XkNE4fY=;
        b=lcXtT8E6hY6C79PMvAFUp5pBTZRSP37HolKhYrRypc3TE6d5z8HCcOgpuK6+RWIU9D
         gh1RMttrhjFbY43TUJi9JGFzvi8WoPZ55n9san+gpQi5leRRg7QxHh+C1Ds5Nh9F9BOl
         khS9rqXrRx+gmdsY2l3pmXqpGrioDvNGc8Z+lGlb7PlrNhpMXn1vuw+Q5uWvGgxxBxyk
         0pTUIfCBYpywlMcsLG0bYqGNzasojljCUs3B5bRem0bIgBjnV4vWIskWxhpaqM4fPbuw
         Xs5J3s5FTpTzGkpTpm8qiN6EvuOJD2a0/R3oJr8JBAPCO0bBB4lg1XuIta84zZWgRzkG
         OAnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890950; x=1798495750;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yG61yFvatABPQgZ5tWILSXH/ApMeO+w0n317XkNE4fY=;
        b=WXjuNvuKWbf8WXCy8x5Wz5EDFejIsMkcH19Nr97H7ooiABJji5cWYYh8e1pUs1VmBk
         3Lg4gCDTS1TPw082y2649oVWCClGbsibrwxm42KZ6CdrQsM7Ba1rqy1k1ZAZRj0xgqs+
         YvJtj+Z6XtLTrd7LW9o771aQ/mLujOTGUFFpGDLKszJcS8mHVeA2dC4hNe9fPH/Y4uQZ
         +vp8vMQPH7cf0qV6VSNd2Iaa4zKckv8CKGK8hgW/bplUKb6cVxX60b/oGXOu7TTTqy6q
         SMmlKKvdnNzjHLLnL9fRfHjWpWPpa2PhxmIyS2FDEdFymIxbhIc/3uM0hvcqz+G3Tycn
         aY3g==
X-Gm-Message-State: AB4q+uGeeRzQmQB+CWUsr+Xxtn3B3dSPm+BSErAX6xnOlFJBwXhiWBgO
	E576bkVz27tjnQ9a/uVCfbDiUvv/m1UFtebQi1A22IWM+44E/6gpnPepCsSD
X-Gm-Gg: AZFdTZebfTZZfsayPtS6okG6yj4hj+XaZXVmBFsO2Qoy1GWrI5mgUt48fVO15yrfOt1
	y7fWTBAVHFgEKipz2bnb+igTzBsLZ84puRIDRb7navTJt2/TJMXAIgoePPC79RaJeW6wJjaMAlK
	GbXMKMyHa0ivlF++rsd2ULj1A2ogD+S6cu0sWN9L8/4t9fv1IwdXptLcEJ6LDA09z0rTnQLXLHF
	8wDothsXJyCd1OtQCkvLq4uuguJYrOfHR4DePfQABXNGQX7+WVNWvGRzeSAmM5lyqxu5k6mBuPw
	G8m2kss/HHZI2F4NKR959PF3HK7rCa1TFCODOJ1Vq3kjI5/MtKNNNp6fXZKJqb9uBHQPSK4WpTl
	sgSia3GDPme0LfFdvJqpA+JbhV+5X/d4l12VyK6SrCaGE4gTrRW2MMT73iSBqquNuWmLg1g/lzS
	YE71Fy9N2nl2fXG8w4yGgzOmNIXXH1UtWkx6TsJVa7rST4Flx8xeeDgP2YGV5t0h0kCYbX/nIfu
	pv9ctKowoRACfd4Nck1s+4P7asdnjKpfY0zoKpgkAxV1aAQqqKRLElrIz+XlD+nw4bd5uSIEpA8
	dMGoWjKDtaoDggL2H+6P0WXOHcgwescDMW0OV+aXsJE6Du1x1Mfe22j1fKwN6G72AUtgXfUKf8s
	FTGYLdDim
X-Received: by 2002:a05:7300:f691:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-38a9cf5a1d3mr10983000eec.7.1797890950195;
        Mon, 21 Dec 2026 14:09:10 -0800 (PST)
Received: from github.com ([128.24.161.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30051csm27234809eec.5.2026.12.21.14.09.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:09:09 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthew McKeever <matthewmckeever767@gmail.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261221210317.1610900-1-matthewmckeever767@gmail.com>
References: <20261221210317.1610900-1-matthewmckeever767@gmail.com>
Subject: Re: [PATCH mptcp-net v2] mptcp: diag: do not dump a released
 subflow context
Message-ID: <123cdad6-4505-bc8f-dcb1-357061aea1b8@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 22:09:09 +0000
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

Hi Matthew,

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
- Perf: Unstable: error:sched-mem-pressure=
 regression:sched-baseline(5) regression:sched-bbr(5) =
regression:sched-bidir(2) regression:sched-clientlim regression:sched-loss =
regression:sched-rmem(7) regression:sched-rr(3) regression:sched-weak-secon=
dary(2) validation:sched-bidir =E2=9A=A0=EF=B8=8F  (1 improvements, 109 new=
 outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-nex=
t/actions/runs/50901744531

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/11a0328763=
87
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1250639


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
