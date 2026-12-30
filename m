Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661382;
	b=krSLRW9PiFkaHTwIpKXqUc152zKe+mEcr0C0P8xySDhuyOFEOpJAyfGsRr7JYhmI01SY
	 Mh2ckoR/7PLrJVtedK4M79BnTrTgw5I4uRIpIa5gn5RJ/Z35jEUKiZqPGJ0rd+W2g2bLq
	 kL/qFMMKvpP6OIWgtkRlvmYIkmQWd1OMyD78OrDb95tgQOdqTLm8173QyWWJ0oXwO7M9f
	 4fVfHoukSKOiFVJyu+r/Kck+0zH6HF1Dh7GN1R0XOiH2cF1BoM9kqFMVPETBEXUmWcNjj
	 W8DQOZyF64fRHPYaxqFO/jOrpsLSLlCNunnoTS0GRAdLwQ+gLuYzDdzXvIkFaq++OtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=JisiaShVl+O7lqzgPtfcjOobk9TmPP0hbL4Pyht/v28=;
	b=DFIPPjGahQUaLfpzjWINMNW1MCE/Sgao2Q3US9bylEq1RCkBUjn3tMAfbaufaueZdckg
	 rm+WkxHgUJHeTRBr2DP9buxX0RpO+pDQWMXiY37W5T84TOP1b5CmhMHz8yQLmPOeDrArd
	 x5gSOFmpmy652yOzeEfv7x9GWB/irm7oZJMF0+g4IPMRyeaGHHP8JJaryWNmZSUEj1qM3
	 hcTgJYppZnr2GWK6viY0+jAVHDLTRlbBCCglaH7JO4NnY1ncRksNyX8pXpPG8ld5JAqep
	 LAL07MgsUBj2jfB2SblfXhAnYmwESGOlrdPIwzuAhubSa9VsLr4ppDLyYGhJ7VjGozQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7WQVBME;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A797606A688
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 20:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A797606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7WQVBME
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94bc68130cfso774381185a.2
        for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 12:09:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661381; x=1799266181; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JisiaShVl+O7lqzgPtfcjOobk9TmPP0hbL4Pyht/v28=;
        b=O7WQVBMExpTivll3dIq4S/xcLahPn5qyq++Flk+mbslYrRm0GbRqhEby7lNu1fUujv
         8lK1JyTw6PDPCa30h2WXcxWX2hVIfacRFZyJQDGvrRJrDitf76of++O2u0laPw8MHZ11
         CDOkmu5BOWdDd3PT57ntykTXCzHpiE3hlt49T+Q9RtvHJq6XnWs1g/DBJYU7X+OEQ5TQ
         8b7p7Kte8ZkLHJrHh0bm3bin4Tl0RssDdpBAAZh0jPo7yHs/UIzBpoZhAjG2AzgMfLtK
         24ifJts7zJhZ7/VIyUyaP/cg7fhlmEEpa2p7wX+Hth2ulPOTm8jwVUAIp9wwZfJ1pjis
         7OsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661381; x=1799266181;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JisiaShVl+O7lqzgPtfcjOobk9TmPP0hbL4Pyht/v28=;
        b=Bwz0T4hP5QT34bVubtTVkhDKKf2QgOndGFWgMh6kFVjDDGb5T0soM4XXs2NGreIzrl
         wyHpMl3pTsQFQwGtke7s+pUcRaJWIKr2WA03ksTIN9vmxFrczkEDYRg4QpJH8LjYkaa0
         AJ8S6JXV4dBe5DuU+7d4lrZMOFZ6RXQMTRsE4fcnkwkjBopCsysfR4uPFgvH5kOmkOCX
         Uc+p1C+FkhbzhzJY/oYOS88bXYzwd2NcJoebmY7LIoj075SkTZQVXSFe1WSRFcRVmUHU
         Rji5lBV0jrsQ0KoLmryeknr7P5elmoBLxYf99peOLC1qvaVZBf4/ChQ3EwDXkL9Thv24
         GfMQ==
X-Gm-Message-State: AB4q+uEBcrPCfpdLvKHL+DvYEdC50s9cxHWEtkVa9ifmxREMAzS9K9W+
	HRkvPde4WcqW9k+Hv/kV4NcNIeuoIiQbfk6b5l9zI0JnI4gbudyhG8rkI/P/
X-Gm-Gg: AZFdTZcq3Ae5EgvNpVwE6K7mQ9XTlQokrX6eFs2at/v5VY5FEj4/mSHIf0eF/AJpuCK
	2Jq2AZaWRgGqooJlSKo5iJ18x4/a7DaTMTZikk9RRHOSSECFbpI9CMx4pb50GjhxpVwi3Y/Y09C
	2wFUB5YUvJ+B5b7WEapxT5RNh8yDU3s5b0Gr5yfF/pWOsY3hib5uTQdVbebU6PbrZnYxlf1AKnC
	5S2wkGX/h//zVZAGx5cFhDxnTlY9LA446fEVrqeOqrCOE800vb4vrYchulz3LG1yxCPV8ZLAdLq
	DnSDTp34GRNnOmU/aBWfrf6c4lSXvdC6nv+f8kLuEWTa7XxTOo0yom8iqFyEiz5Fl+JD4nX11ls
	ueJ6pCXPaYzAn2YRLr8QjWVO+o2JWUlMaGzWPPrmYA1g8+yG0TNMnNzzFI3wJ/D65rXNgT7Gf8f
	WxxCR9B1KtVi7BSkrCKgZx5TB5bmjRXXkJKO4hno4yYUx6vXYyJvq+LfbamvLoJzzgQe8VScMhY
	pGZBOUL0+QJg0gY/NsKgmCKNhOOvX2724njcXUn7XlWdd9LI9A6/cqlNxZEVFoAlgbheI2AJteP
	g/kt9sjfVraOD3+i/ufj79f0z6tCeYr8eMPdJ9KbQvurDJKrE+Md06o/lKnjzw==
X-Received: by 2002:a05:620a:3915:b0:94c:95d5:df3 with SMTP id af79cd13be357-9562c00416fmr5141863985a.24.1798661380983;
        Wed, 30 Dec 2026 12:09:40 -0800 (PST)
Received: from github.com ([48.217.61.26])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm2628995785a.20.2026.12.30.12.09.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:09:40 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
References:
 <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
Subject: Re: [PATCH mptcp-net v11 00/21] mptcp: pm: userspace: properly
 deal with the ID0 case
Message-ID: <e0a8c284-8547-a94a-7175-9ef5889ca91d@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 30 Dec 2026 20:09:40 +0000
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
- Perf: Unstable: regression:sched-bbr(4) regression:sched-clientlim =
regression:sched-weak-secondary(2) validation:sched-weak-secondary =
=E2=9A=A0=EF=B8=8F  (1 improvements, 83 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/528188=
48951

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/8dc8781cffbe
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1257286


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
