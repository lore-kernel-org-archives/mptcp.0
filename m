Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209006;
	b=joWdgBrqkyJaAw869IxlrzzYpocsyVjr52H2PlpPo+iIaQnh3gFYinasTuVDYdhqeAKY
	 Rh6+hrO3UixOcQFLhbeSacirHE4Jgw2ndXQQ/w7obXXK2Pz44wq0zgWN5FTwBiXigwEBS
	 HqoOzFdxMadTkW1t/1gYlpfHlotC11+buy5hicvGqGrNvurnexd7b5cFUv4Wn45KiIdBL
	 EuxeMBPO7z+x6CeVDKuohcWlhvG8RF0rimSBBHoe64c0eXIoH6PKxGQmxTk5kF74kx19R
	 QT/tQ0Mc8JFgrh+0vLW1li02LntkvD0rErGIwWT3HIZ9TmQHKitqcX6Va6yub4SSiMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=hcUQGMrijCfcmUfQLboakRtLjrNEJ7h2uuSBGDcgDFQ=;
	b=V8ytjPPrE553AIdrH1q7Y/ib8Y9J89Q70daDmB+c5BPNX7LGBjZj/0cIKgau8Vy8pcMY
	 YVjQe3/0JiBts+VhChU/1sKgbfAIM42ouVC+fvGpV01BZ8Ml+z9qx3Cl7f0kbSPrsjeDT
	 MksUKYJbY4qsIiKQz1uABhpTSp8f1EVYRk2yqNTMi3nDAaZch88AeKvmbYV2cn309xnXR
	 DTY5GEditiiJAQka8c0mgSNPFr8fdDjDiTrr3VoYuH2/2cSVKxjc6oFdB1IFzG/A8V9aJ
	 /OlNg9DE7UGatOa0jD9M3Hk81acR0kq6pINY64QT2PsTQbe7srUujek4teL0aLaa8ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uB5YtMI2;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673FC606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 14:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uB5YtMI2
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7656669f6so20663095ad.3
        for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 06:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209006; x=1798813806; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hcUQGMrijCfcmUfQLboakRtLjrNEJ7h2uuSBGDcgDFQ=;
        b=uB5YtMI2np+K9rRs+eWTWb1umYIDgCMU6Q78mvjr7llrnBot7OHyiSKV0QhwRK+OYZ
         dXh2q1VDJdnbq3jJD+lB23Cm8qRMhzmU3IhB7FI87ChP5EJkqY46sjGdV56SyDa0lswh
         ZQfIovQUoZZt0XoR/OFDT4/pZ8A2xWxPvJpwiq9KkmJ4IkDTJrq/pBTTYQlkuyJAXLxt
         Nnh15CcMruohjRpndx0f2gXG4lVBP8dot3Xk/0wCtJmOGtVFUgJATIoq77ZMXGnf6Ty/
         VEtpr6ltLbMJ5avlRnM4SxspEkrMcLdPnZCPWU8NJMGZs/RQcwmc8+1gF9P6BzbmW/nn
         MI3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209006; x=1798813806;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcUQGMrijCfcmUfQLboakRtLjrNEJ7h2uuSBGDcgDFQ=;
        b=A7ONzHfGbS4dwjjr2dwxA3bYmcf7ls9BbIQqu4MHVX+4pNQAOBda+Af5qnEk74HcJa
         BYtmC1jx9zIinO5Z55KYB6wvAFRn6hojYXVTyxQxV9mksu+Lcq7TDiz6fKCYfO6f6kmX
         YxIb0UXr6ZmX8NwpXNdszq3QJcpkyBk6Y9nlWgL/0GKhJZ85gs2dLZ/A1hP58H/lJt9Q
         05ZC+rLn2OZ1YO5KYv2nSLIQ0nZwmK/5ZS54VteVzfKs/5m0zjM+uURsSuMrzu3kx/vh
         CdUx6r7ARynLuisDT8MxBf1VxQ3gIT2TpaiOZSxGFNrk3ibTYlvYWSq2yvo/ZjwX1UOp
         JqIg==
X-Gm-Message-State: AB4q+uFRTWYXSLc9oM3f4grYD02IOa6g2VESXIVwRNsnwzSYKoUI1Wur
	b/rQ6vZrWUFO/P77l7YwusKKY704rgOZNg9YQiLTRV5/kalN0QzJcTQ=
X-Gm-Gg: AZFdTZeJmwP4Cb8uh61SGeVY+zjbkleDkQ/AI6r6jz0bUh3PVhuf88Fzq+DdpQiTARk
	bi1tzWorDPxVCLWXzTF6ATvzbUHtxDd8DewufM/A0Z8IVqhZIeirOnONcc2N+rlkWZEa3FzGey+
	xECPw56UyofpU5+8ARIMhabm5YR30jM37D6iz2Xg7o+CZUrlhzUmF2OTQkuJBzpWEFAsaCW4H5F
	ln/ld6IjaXnhFyO8RqoBy7YW67QpQ0gOHvGgSy/hRL6t7aL9cs7ie7gVoiP0oZH6TaMktJk1+YH
	370SZrRaYN4nW9tSKkEttmUNGuAGdvN6UjODjYMWPP6kWsY6di8/hlP1I/L18WWbdXH6pF9/zpp
	43uhQ2dk2hI7ne7pbIQFlnChWgnjL5pTVqYL91xuLwkQHzY6A87vXk+1u4bAONOfAhpbe0bLmeo
	PKy/hR/cxL2GQ3rT6YdAxovJJVLEhqsaIbRtdHoaMdNfE7vXA4+w0Yb7EkGVW0W/qOaPmfv+/EG
	ODsonitd6ZebDsBd05eEUSMJNkAUFzYjZ5cdpUqbmuxKdGfy/vQXUccoz5rURxz9KTgELvvpHHh
	im4JmYd6+w41l7zCTTZMef1ft07LiiaHS+9aT7dMnEQejbY6Uw4NY2I+xff/inI2w820POcDITm
	pY2E51xIXrOqPrN2YyOJh3U695W7V51FdKYJx
X-Received: by 2002:a17:902:e891:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f77237af49mr102112555ad.15.1798209005686;
        Fri, 25 Dec 2026 06:30:05 -0800 (PST)
Received: from github.com (ec2-3-42-157-65.us-west-2.compute.amazonaws.com. [3.42.157.65])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c6e22920sm17404995ad.22.2026.12.25.06.30.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:30:05 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
References:
 <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
Subject: Re: [PATCH mptcp-net v3 00/19] mptcp: misc fixes: extract 1
Message-ID: <86443475-caa2-526c-9acb-e9c14a72eed2@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 25 Dec 2026 14:30:04 +0000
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
- KVM Validation: debug (except selftest_mptcp_join): Unstable: 1 failed =
test(s): selftest_diag =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only =
selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only=
 bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only =
bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bbr(10)=
 regression:sched-clientlim regression:sched-cpu-preempt =
regression:sched-rmem(3) regression:sched-rr(4) regression:sched-serverlim =
validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  (8 improvements, 129 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/51793376639

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/c9e5ae3e33=
0a
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1253789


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
