Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459955;
	b=Bb65VKK7K/DuL7keNRBfGTmY+LrtVAFXgnmiGGx5TfdOFUa45hainhSlcwgXwdWYlCCK
	 KdQh9WzWFhoodS5ycOqUreN5hHC1pyejauOoDxefxgAUgkVBLGD7Ml8IVznWY37c9Nbsr
	 lZFyFhjAvVBtd6EsNiMXYW7vIv3NsWx5cBlmHE0E1G8eoHNRDctiJJk/TnYXnF9bZNRXa
	 WeTq+n0FUiSYiCWuayTwRo6yBn0thNiOvqM4b/pO5s0fVU38s9olXouONnLbal4RjTL5e
	 KdCTzXwbTJgOOs1ZGQHKVBgA5YwxbFjS3XyP690DmQPw9yuiVx2RB8C76/Gb5hmdhsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=GGWLqO3ErjYqHYKn7b8hVHQXhQTFXvaJ+QFymOzz4pA=;
	b=b0gM7L6YoeNE3Wq1/I36viONnAeW6uorq08p9zK7IR8J+85lOJ8YYsr6CE+pMDRM80FA
	 54c7q2aHBR9YoCyunlZBtk5dYkYld5ltOrDeWf7Bn2qAmhQ0koOOW0zKkN8K2tZZIZzU2
	 fUesuBOKMWc4L+QeOogs/FNvMYS7vyMf0jsDg8tn1qzQwE4BJDDZu1nDzKbgWjpGw4qzO
	 CEhw3qDIXU7gCOCduhOjAh1kHWAOpqH5wEBe4CJboUbyqSDqNB4W+oJMq1BlxcZNZZ1Sp
	 QEvdTg+xhMUiEsLOBsEEB+sKW9BGR4cUUf5DZ9XPqFhlMH4a2hDc/nEG1J+tCMJHI9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQ7uJ7gH;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB81606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 12:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQ7uJ7gH
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55ece5e9717so69818221cf.1
        for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 04:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459954; x=1799064754; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GGWLqO3ErjYqHYKn7b8hVHQXhQTFXvaJ+QFymOzz4pA=;
        b=lQ7uJ7gH86BkLa0nviOx8u0T8Sgwqzp/KsQ3sngEp6iSlYYGRjiibp7zzLA/gkt7jA
         RJupHGJCId4CR1E2r1zg2Eb09MyLo1nvoSV5VqwwXVI9tMlOsGbuT/KZ/knsl2xc2/xZ
         2oeopyR8uwbi8vn2v/HkmHs6Lht5xP3BLTtYMN7bMayZD4umlXK1vxBxodJaP2ngMAQc
         hcxfpv0Rno4fNy6vtVUoBEvCIR1pt75aQK7pnS2odza8AwRFNFNTdJJ/O+UsHw0OZhzp
         klvBqnuDuK33fm1U2HWtFH+VGnvhd3lS4ITGOjXcP0qSH7oVfO4DeEg99solFqBQ4UHV
         Lh/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459954; x=1799064754;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGWLqO3ErjYqHYKn7b8hVHQXhQTFXvaJ+QFymOzz4pA=;
        b=sQMQlglQ9Kdrp5hntnddtQFpOfVGrNRdJVOEVQPKzFzogL7Kk8owhyuokYHT1Q6TL4
         mY38GKU7dLsekzMiXtjVtlhmBLSgNhdsY0dX26F5EsoOaaFOcH4Ynl4MOQ8WXBsxzNWQ
         5d4BMCvJ9F93K0zNtWnIblEBeO3nfNYvL+7KYD/4eI44hXd71A1UBVU0qAbnRSBm8oNx
         jacw7gG0dB5nQlNuUlCT6U3pfyixvX/UFdbEtEd/BPG1vlH27kW9YxiaISllB2Wu7Qq9
         x/P0cTOUj9wohOihS9sOBjphpxvJjWDTA5ZmP/lRQbStmITW/MuhhoBO8Jf0gVRx0W4Y
         kh/A==
X-Gm-Message-State: AB4q+uEGHULMjcW9Dri/8GZrpbOqZruwKJsrku3oyIukhgGp67dyJ59d
	RKaQi1ex9ZpSDuVKG41Lo4VP7YTEjdWJ0gTW8iZZrz0g4LLIViRn04k=
X-Gm-Gg: AZFdTZe9qv/Y/LJuJhjWMHBsSAqWJdwMdhX33RsiDkaX37h0pBnrJXsL64gsuuMBoRF
	x5NWecMesMhTkZBBPRypdNqUHjqBWWr/VbUvwzdq7/0Oq70Wy6mkBnXpYTUX9Y193h5ggF4Shv+
	8/pP4vKrRDLBmtKt3Aic4sGppgBrKGcmKONrWttoHvOcSQNMRA4WUJQ7n1sN8GJAEcdsInK0dLo
	pN/Xn2IRTxhwnypO3W4iPOJAnw/j4mWzGYXrNPaxSWNyawq51B4ZKpDyWyoFFVquV4YCgqBtKkd
	0ygveIyke7xObG9apDUhbkerdDjo4VVdWeguXUi+sw0al0+2ApW8I9QvI5tNhNsI+stppRr7YIP
	yRi3NGkPr8OMOzZeEXMHvi6jUvUlIVUHiU/m5qlmkMnFpSVo+zPYkLOie3rE2qGqHGhDfnZCa90
	yLE/XXo4dJD8r/yBsEqYn1KJrd6tM6iP4XjYlN/t6q+I06kqj8WaulpaUDNpsVNOO+ODq1NrFdC
	7pgGG4X5y5sCg3csv777aBQStIKx1AtTtwtE5T+BTbNzJDeyNnIKCMrh1CWUg2bcC5QLpJHcUAF
	T4DWsZdV5h1Iwc6XgmpA4p4eZI62xqF1EIU0g96A73kyQHQpKdKIL5eU5heMp0zabA==
X-Received: by 2002:a05:622a:2b4a:b0:55d:b673:cf4c with SMTP id d75a77b69052e-5608c93cd44mr320674761cf.9.1798459954306;
        Mon, 28 Dec 2026 04:12:34 -0800 (PST)
Received: from github.com ([172.174.126.251])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92495da04ecsm184795336d6.26.2026.12.28.04.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:12:33 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261228105605.3800235-1-eva.kurchatova@virtuozzo.com>
References: <20261228105605.3800235-1-eva.kurchatova@virtuozzo.com>
Subject: Re: [PATCH net-next] selftests: mptcp: turn forwarding off in the
 test namespaces
Message-ID: <8d3232da-6944-65df-8032-4232061937b6@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 28 Dec 2026 12:12:33 +0000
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

Hi Eva,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline(5) regression:sched-bbr(5) =
regression:sched-bidir regression:sched-clientlim regression:sched-loss =
regression:sched-rmem(5) regression:sched-rr(4) regression:sched-serverlim(=
5) validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  (10 improvements, 129 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/52284292424

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/80c0eb69b5=
44
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1255256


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
