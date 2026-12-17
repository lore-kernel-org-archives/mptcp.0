Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511635;
	b=AHUM3r4s1gLwnW2Cvka17XInfpZR2NF3Je5byMuuaW0xGXBdLHca51HiizGdNUXTzdqB
	 m7TyKRu/BLAS1GEcq5kB7hiMYQBvPJuYxyC2G2+OSa/nFjYVj/ICv51BhV7toF5aDu87X
	 SA3geGZnHn8PA1oYSfK8jnVTRG3AW5I+xDV91+0L+Ebx10feLkpOKDDGFu2dfR+0oyoxP
	 5D16hs4tAMT/9KV1ZnGM5NE523rtRhsj61waEWQMNRgsTUsGnULLgLPM/oLBdm11ATcQe
	 3ZmB/mXl6wdMsBY5hlnIOyvvbB7+M0YoAGsNgHBnPWIgNiDjkKvY3s/GN3wRdIk7NRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=Y908GzMSRFqL967HHBDa9oU3x6V3IrdVOlRMYf9MSyE=;
	b=bnI4nkox4f+Q53emNeTZV0zT65EB0SliRT3aNuXJ+Oh+eKgxjcJbjXFdB6pmLsdgtEq/
	 zKCAxUgeBcgs+Jhw6pLD6PgOPFZAOO20tLOR4uLYhEoPCp9Ven0Mgv96VyN9YytdbWb2C
	 ws4MiUtsPR7B5J7nhNy5l+NV+gKsYEC+FuDx/WLdhlt8WzKFO+1M5qTwWBgKNr0z23eHI
	 V500c7fPp2+ybS3UrFyPDSH7/k5fzrnRyG3AyBGLkKBPtfL5IvUa3AhJtbr0C8MW4Ik1E
	 azfxZgrPLJPSdC63zL7DVrgkVoKU/kaNfgZ+MMIM+yFXdPY9OT/Q7nj91/ztUJDIV0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2YEjphm;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849EF606A31D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 12:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 849EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2YEjphm
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71dfc4d5104so430749eaf.1
        for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 04:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511634; x=1798116434; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y908GzMSRFqL967HHBDa9oU3x6V3IrdVOlRMYf9MSyE=;
        b=o2YEjphmfdLSEe1d1+fiNcE3i9I4IxkioTVrGnZ6bi9vptdnwW0GGaMQfJCzAABbVN
         NZfQu1UrpbW/SELsFAK6PT0B228Qb6Vzuz2/2D6xx2U6CYDM4ugGyrN+QN4COJ5Dw/AR
         fsm1vy2jG444jq3LITE6gWEKqM3WrB3bwY1lQWCGTTRhLpMxvYk/Fmihu6o7t8+vCxR8
         cM8cP2oCYJ6P5Ptn0/Ybp+rWF4ytWTD8TZA68ghTJKycH8k8PSeIjuBhQ+oK5ykXHihn
         PdXShaQ2hcgnX62iZxOuA3zAovCHISgoF+1/y8aA+K3qyR8JZsgTUvteI/6mCFCg+nG/
         Kyug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511634; x=1798116434;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y908GzMSRFqL967HHBDa9oU3x6V3IrdVOlRMYf9MSyE=;
        b=oTt+s4CZrzC9scL9HtTmHJ1/SiF+CuL6/dVRmKakGDE7iRWz8dJjH6jdhWperie1DR
         71qJmTQtwhapm/LvyAx5ic9BGR0KkBH4AlTM0Mxo4CjIHqqtTqn11D5QarsmTQlipptE
         WfDXqkrMiX2VfiyxP2AyDttvRes2/dX3dzHGE20Ig57aMiiR0j/KhVGZ2KQ5LaLvMTnO
         59VR15e+Cnq0GFqLYfgShU9iMqSu0TbN5GsWjKLYjKBxmnTDU5zN8JEjq3F94HAE5IL1
         UaTcLj9C02YN5Gv8bLRBcOQOKVyFXeFQvshlkeC9SEk9QTikUo16fedEucJsGfVaQxS9
         l9vg==
X-Gm-Message-State: AB4q+uFXtDn3/jj6Lr/VHZ8/QilkjlCahk0W7Na5uoUy2Ft1YKNQXhJD
	HOD6GIzzR26gUK569YuN2wkH7uG8kPYcgyzYRRMS4oKw9TA4Y1IUVHU=
X-Gm-Gg: AZFdTZfH22YcnZ6dnagP9Q4sw3Qi4ZngvagDNEmtFja1ye7IwcVEWxEq63CC7AH0+J9
	m8ybTl7XYAht6feCC7hCJxumIgP3JErcToSjkS8rGUIe1C30Jw7bxEBLFGZFq+RT9VNo5ofwaNa
	MOk3ozC/H9ydHHRFG/LOPL2XpT1NtgjN9SEsRL7ZTBQ/4jstqZJrxgzB2O+A2C2iXAhL2bNaJD4
	KRv79fYBbuHUOXKlcABQ/gjeMNCQgCNme3Y0uY1zNF5Onu4m5PJq+qcanVnX6YlwMq5EXYdnQ+D
	YqmOuIHsnxGCxph57SYzyXu4rYP3m68H7JgZJu5x56Ttm1PyD07fgeeJLLUcnJiqk+u8GbsZ091
	F1WuWaEnjEoNHNVT+0yO7Sf5fbwEUl/B0p5YoZj9Xe1qvs+SJtjhywxDWedykRoG2R7zARZqY05
	fp//FZgHygw9NIbbpQSd1hZOUTLCt+pIypwvotmpvgtEZjAagcJJyjC9iWsag4hXg6iVsuK7Pau
	rSJlZBkZmRbEGp1BdWBGCNyC66Iq3zL1AsyHz7fbeCnvkos2zwfSYxEksjlaHP7t7t105VJ68m1
	58GmsnoJAe0SNAafflVodZ8A9FkmQEheRtaSRFA8qA16aJ5zomdS4UHrUj92ErSe
X-Received: by 2002:a05:6820:70c5:b0:71d:d780:c592 with SMTP id 006d021491bc7-725dfce002emr879686eaf.74.1797511634359;
        Thu, 17 Dec 2026 04:47:14 -0800 (PST)
Received: from github.com ([52.165.102.166])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm5660884a34.0.2026.12.17.04.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:47:13 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org>
References: <20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org>
Subject: Re: [PATCH mptcp-next v4 0/6] mptcp: reset fully_estab after
 fallback & reject MPJ earlier
Message-ID: <76eaad55-b4ae-ef97-8f8e-83323813c062@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 12:47:12 +0000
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
- Perf: Unstable: regression:sched-clientlim regression:sched-loss =
regression:sched-mem-pressure regression:sched-serverlim(6) =
regression:sched-weak-secondary(3) validation:sched-loss(2) =
=E2=9A=A0=EF=B8=8F  (8 improvements, 78 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/500432=
03857

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/863b4c87096c
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1246574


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
