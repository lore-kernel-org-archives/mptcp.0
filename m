Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725293;
	b=zwgQH7UyeKZmnSmQ/ILkxP6n48Afa9YDYLqHdLtfQ/1xHYcLA5MVS+lyrwvAnPf/7cGD
	 NfDQJNkk41FlAv8gK1XI820yYrLuRh/9QZBVAnpN7WTjqjAvA2rqN9oug3gVdJKzJiNom
	 sFnnUQhGx2D6wKZAev/AFUW5twRHe55Y0CE1yLXSX6e3Fmnzu7+MMs+zDNA04om9DVqmh
	 Xq6V51ycj4+alPOwGN3Y/IEMTc6W22gjsxp6sZ9JyRAjolgWtAFcLfXXWfDCjjAoPvTmu
	 DUb30iJHN38SGb2zSKiWj5+Oy1Xp9TJYWC+W7Aen0gIOsoPvD32de4W00QoiJI1ZdSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=iZnxk1sfkvmHW0VNmKHstr6jhG2AYe4X7vZhxfdqsN8=;
	b=gc6IlsWiUg7StFrwPhiTkwBePNMAzcAbzmHn/b8e+xTLrfMP5eDGI1xPrVd78eyitTiq
	 SsZLhF7spdLSBlPUc0uk/RcLn9/N3C4x6b5YcS/FrnlmdEjB824iNTa5E/jYfGXKXHdos
	 lewnA2+SOX7JmMGYssuoE9LlkM9RQxnyp6BSl/cIuhoTJpRwY6b9NFYGd3egLygqSbUvu
	 2szRbwKmdUpCxewfRxZUXfM4OFfGxdo7c2GCe/ME5sAVBiVvZrCaOSJZW35NQ2n9nNi8V
	 GmVIHolmYVgYifEHN5bxqJ1T8tFVmdE1MVOWpSAXER8He5oZUXZdSlNDUdQM200Rdpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtNi0M6n;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC6D606A31D
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 10:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtNi0M6n
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cded697ba49so259419a12.1
        for <mptcp@lists.linux.dev>; Tue, 08 Dec 2026 02:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725292; x=1797330092; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iZnxk1sfkvmHW0VNmKHstr6jhG2AYe4X7vZhxfdqsN8=;
        b=QtNi0M6nTLVmhaEds/pYc4Tpl2clk+NOG+vY5ykpIKKe4vL33CgOyDAlAzwlH/PwZe
         MtPPkXIPq6oQfgiKRBJH9Z0KeZqX0cDjmvmTHbNPTDIL0MLTBMIOPDMgeBpX9Xq+9GuT
         MOPmii6Sp77PDk2ieZT2f+wmQ0k7ApK3QEwDnxQZJCGDwrEtgOKsM6rNncMaGm3OZtre
         rxKQ9AiPkRhq4/xqW91oP63x5meLEAV8EQQ1Y8dTaqDya4Gl8bM+d5CLLQ3/3YQKnm8o
         A0XP8Ty3+5vCKxSx3iymimh/HsnJWpQ8+I0AKA/OrSDtkTcDe50PJlkeb7qkiUd8o/mZ
         LKKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725292; x=1797330092;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZnxk1sfkvmHW0VNmKHstr6jhG2AYe4X7vZhxfdqsN8=;
        b=OgGEWTmiDTk9s8hgaH3CYxSkCbvwyfk1bGkvqEBUtEzW6lR+y2LFxSO5FlyxpTQyaI
         p6ibHQ6jZKPQZksp6AOdvxd1n+SqN3+G/QGWtoMxeVlggENs3zymmoMKlJoH9R5cDmVJ
         kI4uE0/FGvaczF6DOt1HCgFlKeV29YVplBVdiA97Fh+dgBx4FWRzFYtWcyA+dYdZ0uOz
         9bvhHMRFqgN9xIx9SLeEyAL8ewuKKa5td2skpWEuNowfpPG2gTxUQCWfzYJ+cvnCo2Se
         hW46EXEthCtdBEY4wi4ldy45cNWWsqDFBL9bnoGel4b8cT8BySinXQV6Wamr9uZmBg2C
         o6GA==
X-Gm-Message-State: APuU4Z8sGgiGn5sr5nVUKcwNUIwK64kGokZwDfjQsNxwy5PuHrGNgTZi
	OrJVNmnYr7YaoZKqyqzi8Y8bF5mtdTSwl4n2vecXCRhEP2zhuc4y1tB23k+y
X-Gm-Gg: AZFdTZeI1IxCo+9LUV/r4b7qbE7GE/YENbUlK7rpdDORrp2RfbL+BdoA6RcsAXBDzTv
	R0hRnJ0FwTuX40TSln0rw6FhpfFp267ubXwaiTrerMmgP2G2govM5xdJXIoQGYh1TyYqawZEO/b
	yFLEPAdiszRymGhsNOgaUBiDPLKg7EzIEBQA74kkqJ8JpXCmgGIU3/y8ZD+iltaSU7K5jigg1bi
	SUltfiBp2Xmq/CpRY+JHdnzeVBnyJbPfwe2WL4rKXmiJTlU/S7Uydo+G1gcGyvBs7Z1yUJz2w7N
	po7kGMhu3EAknEF/0JkoXsWlyGyEwl1dik3/G/IjCEOUGVa7GGvkcCZ2gZQWFPH3Yk3lHAc7251
	AtdGxvpXn0RfLB0LB0vGzZ4RaEGeDQYAEhnWXwXhjI1JyA78n3w+MS6CQIWTqwLPXMo2Otfgmoe
	AbH8vnFUmIz3JZCSo3TQnPy0OioAE4XHSLyX7HJXJ+47Hl3cR8JT7aXPwWEQki8G+OoCy8l0UqW
	J0w5ZKvCgZCCtpCac+sDSCVowAZTI6Fpgql9e9hPyjiFelv4GSa4/UQTluHm6C32SXNNx9BI2Lx
	fS1kBMPYpofOc7yIxXyUvwn4OZ5+WLx2WgV40NDa0XcLBY90cz6oYDKT+0oHRZU7
X-Received: by 2002:a05:6a20:431b:b0:3eb:4b16:1afb with SMTP id adf61e73a8af0-4156241af35mr14120482637.56.1796725291916;
        Tue, 08 Dec 2026 02:21:31 -0800 (PST)
Received: from github.com ([172.215.231.152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1625bf431sm1426577a12.17.2026.12.08.02.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:21:31 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1796720923.git.tanggeliang@kylinos.cn>
References: <cover.1796720923.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next 0/4] Fixes for DATA_FIN
Message-ID: <120f2d68-eb56-5414-a7ba-791c3b51e735@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 10:21:30 +0000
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
- Perf: Unstable: error:sched-mem-pressure regression:sched-bidir =
regression:sched-loss(2) regression:sched-mem-pressure =
regression:sched-serverlim =E2=9A=A0=EF=B8=8F  (1 improvements, 80 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/48030403291

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/6d42890fd7=
9a
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1235434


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
