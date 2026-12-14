Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276466;
	b=Y/QzyQw/jsnUyDQji6yN2z3/PcVlXBZaSutaAg+1dl6TVV9q/xLxd5K9ssV+LI6NlZYY
	 adRPq1t0FLGXqEy6mO733s1cBk01EOpqIlrHxuvapOQ2IEL1WrLxBZ1o9bBmpvw6Tt3+s
	 MRjLN64WZVKkFI/rxakjvqinBa8Q0oxTmTCp4iqTgEbVhuZ5zkpFES8MjpD7YzKnxIQLG
	 75TaSyrS5AMHEYtzWrPUD61lAZFlpg35rRA809cBNOB7W0XXBggenJFy2UZFWYeuJZYbO
	 zIlWowXo8D8c8XQB7b++1EmZnvvs1I8X9nmw0K5uvAfqrrFdT4Yl/2NRmvfDzvdGS4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=WkxdiZIG2nJHftwlVcnqgZmPrNHKd38vPQAYOLDBF6k=;
	b=gYzsT6GIQP6Vb11wE3EiuplojFcqdEXnvT0FvY2VEorwZbsypLd7+UTaomPjOaHh7eYV
	 gmmtf0CKhZ/i167OuaHhqQrUlAmF4c08QVFx89y8xHPKl3CA1Q8T1g4ijuz6V0hC/+xpu
	 qkrVy2CZvEGRSQAM0MxRSE0Z43aLcOr0iqmG4GEX9Iefs4Efq1Ji9k9noP7eDkz3qk0yU
	 wwxrOlMVOe5AGP860ZWT6d8b7flau4ULM7RsBn7YSDFlqc78rlIAm6jfgQ6Eh8Akv60HI
	 ey7yTyEJqSlf6RAZzjQNYNUmtyHao3sVP36LCjRjO5mf0WvWILaxaOlFL+bonSYgS5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OG+tFuJy;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B35D606A31D
	for <mptcp@lists.linux.dev>; Mon, 14 Dec 2026 19:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B35D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OG+tFuJy
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-864d8135184so197148a34.2
        for <mptcp@lists.linux.dev>; Mon, 14 Dec 2026 11:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276464; x=1797881264; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WkxdiZIG2nJHftwlVcnqgZmPrNHKd38vPQAYOLDBF6k=;
        b=OG+tFuJyZOD366/7f6y7E4Ck3eNQDS7gvOOtamr9ZO/kU7Eq63fCWW56OpZaCCIU8F
         TWQg2wui+NtyhbJd9hB+d7U+gD8pZMABJrVHZ6FCgp6dl3u6iS5OZInpBwrMv3aBaC+0
         8b5wvaw1zb9QOmjYDmlQppbnVkeTsK6TtnkujapLQm6ekej+dHo8z9BM9usahYz0f5N0
         SmnK+ELySq1LfPWUyYG63YZMe7spNzgVj7mZuo2OGFymQWke9DtQBMgxkfxu7Og8CvOq
         NCdss3i7Wk0823hliWlYC5EhJytsB45rPtLA5uovoZ5oL0rM4T2coifqi7xfhCXgKheT
         BVuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276464; x=1797881264;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WkxdiZIG2nJHftwlVcnqgZmPrNHKd38vPQAYOLDBF6k=;
        b=Wpn3T3pPLSRPta94YzRA/tdRDJ/ZFwXyxkpma27S8Ke5v68cSy4pfInG1DIOynXzkN
         MJzSalnG6qVqWiZqK9ZECEW5y+LaBa1Pgx9v1eXcw2i32J57vh1vj2smM4wY5TzAw1UU
         IVIOPF6jZFi8nLlQK2YGwsmi1zzP1gvhPRUrMKKfD7Nb4aNfhpcmH+GU/CvivDxKV9MN
         Y8yO2ECFTwWhgO2I/QJo8qJo2TtlbYNxazXKC5HFulYf28bAEe4aRL8a5d6iDv1w/Q0P
         3iYcFmmxU717zjlTnLVQvz43gfpPqF1kJJfXBcj8QlR0UDYLRufDt8Tdg7EvrvxarMsv
         KzsA==
X-Gm-Message-State: APuU4Z/WTZSQ9qSY5tG6gkMfnuVamIQLCYe16DT5Q3zQ4b2dLqiw0BSw
	z6A/oHtwBDF0E0Tm6KzeyQrFeOanG2Uu7Dk50CuLLHAuWKtbE2aVmZM=
X-Gm-Gg: AZFdTZdPRKMfCAq8d8Ojegw7S1GcjQSf/p5RMjrSZUJigRbUTLW+GS6W9M9IZ53554v
	UBYivAOaABIsAQevHGGP2pq8JTcdL0CPHt+6vRP2gBTgZfLRddQus9rb0wXXZ/l6AUBCzN+B0JN
	MbkTtod24NIzXXh9+G7QDWANg0Z2D0IWVztK1tBxYA+TVsGmVaObvCCI8OHifKTUIdbbbtFaUgF
	XR4GGCdtVTjfCMjX0qTFI11f5NCuUbgawLAxg4BG1Aq9mqRXY1Br6qhdf7Ip2SyxYGukF6prNqu
	KmncjwyPXlt4bRQv9sDq5lFOpICg6SvK4DbSThUGdjhlc8Luq1rti9dV/J2V0gumbNLQXrua6w6
	dzy6nG+K2GcpinzMLB2Inqoki69KsxXJw4aPYwsHYpjpn8djskpdFQc8hHela1YqtkS7s13jqPp
	B56q732YbjGdyVSBRgQ5QjC00HP9XXzGKIsMiEumkwbjJGvT1XcBCr3uDYWDBTJzaK85keG+Bfh
	QYGJcwhv5l/2ei/OrCQoNfT0NngdRGG6ooB1/f3MmTYykFI0yiG2CLSyVJcHG7vyao2Ov3Absh5
	o1TkCgVbZKCi8sjCy9AmJrHKBynkZmH2ZDfWzPp6
X-Received: by 2002:a05:6820:1c93:b0:70b:8831:8c5e with SMTP id 006d021491bc7-71c5fc069famr7154225eaf.51.1797276464168;
        Mon, 14 Dec 2026 11:27:44 -0800 (PST)
Received: from github.com ([40.84.221.23])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fbecc4csm5922099a34.3.2026.12.14.11.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:27:43 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Ian Rogers <irogers@google.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261214181332.532193-1-irogers@google.com>
References: <20261214181332.532193-1-irogers@google.com>
Subject: Re: [PATCH net] mptcp: fix 32-bit jiffies wraparound in
 mptcp_reset_tout_timer()
Message-ID: <7320b5bb-9e52-287e-6487-d8fb92c9cf35@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 19:27:42 +0000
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

Hi Ian,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline(6) regression:sched-bbr(9) =
regression:sched-clientlim regression:sched-rr(3) regression:sched-serverli=
m(3) validation:sched-loss(2) validation:sched-serverlim =E2=9A=A0=EF=B8=8F=
  (15 improvements, 58 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/49361751430

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/f223a6e1bb12
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1243331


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
