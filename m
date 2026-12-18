Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621383;
	b=YV1fWg/4cQzXTsvef78xbf2qexfIMS4CW180fabwB5fotyzngnp826CVkXrghNeiNpCt
	 7To5aoHWE1/xTR2DnVHKrMsLTpzln0LMfylRfG2qh/cenWDgzgHNvZxQhypdVjmcgTCqB
	 x4bWQ5pJpaRwifdlZXk7jfat6Wduv56z7nXKOdN0sP/azQwHOpOzT7ep64eFYYHgRNISj
	 mAhBM8ABgex9Elvyw4328ZuX5gVeYLxTIR0bw7BIIAxSvPElOh4hmoiQidjEEiNK3jx1G
	 9m4jWNwjtoqxoIFBF5+hWJGF7mV+53IRWyD0NEqcLEkmEmVbpKuXkTD4mgGMWCLmkxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=DRUklV3Gy9X5Oil9her1y7ctRj33ZIRmk4Oeo4iILhY=;
	b=1QA2RNC45izkmrWH90hw/dNd46vwyIkIRh6RVbahVIfvd510LnI/FWRMIuO9UOdmysLd
	 xVAubA2KDIOXnnJdo2v2IBlcbbJIIUeKHs+J+RqAxMtuk9NvywJDazrtlPu95h86LPV8x
	 o1QwDfTht97aoCBWGC46x8+3pEJNyUI3nBt+G8fXGKsvX0y7RVjdt1rQSVqYfVUwcmPzt
	 z6B5H2PMcf+IOUOC1keaFRsy7XkmTiJVCm6LsJb02BwT9KPVZ5H2++6lKx1rz9aQycpdR
	 2T0lDGYLkwGEO5QiuOiTM2MgOsELGH7SwU8iqyrmyVOrrlE/dYL/9xzoR1663u21RCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2CSf44b;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454DD606A332
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 19:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454DD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2CSf44b
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so6602336eec.1
        for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 11:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621382; x=1798226182; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DRUklV3Gy9X5Oil9her1y7ctRj33ZIRmk4Oeo4iILhY=;
        b=e2CSf44bbBgDQRLiXVXehE1Wm/yVCrK7gmIrDdH8pNXmpGhFsU3bm2jzCiNmH7Qfkp
         NFCny+MOI236rs4qU0Iz2cnBTCVuTsiNc5NhXar6AbrPiGdOXvEr38cuQGgrl9gNOhoS
         HnAkPz7ZaxYmk3YDMiZsG2Gxmr1hMwEQ890gTXU2dKb1ngitT0i23Ke111dytvfsDejC
         gsHdYlmaLL2eKKrIaoqzi9c3nukieYB8A0GjmxudTE0xbn3JmfStV2DleXRgPanoC2LQ
         DqwShcpXmVaQQfKxYbxLm+F+srI8lP2Z54oyBI8bBPXuxnt9sjS9NfoB5i5JyV/sqpzX
         QQfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621382; x=1798226182;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DRUklV3Gy9X5Oil9her1y7ctRj33ZIRmk4Oeo4iILhY=;
        b=VtjROzo6zcTwwvuG00CudO2D8pG+qPz6vTOO4XM+eJ8jk+3DiRnl26cLHwq2CWvOw0
         iqChV5wrD6a7/ZiQru3Lz9qu6ssY/k273WzRa+REKTJ/62PYlt6Yqi3KgVzxGrtiEYPn
         o+Luey6CI+02MRquTciWZnjAf9QHuEab0ZA+ua4Iaz0Mn/aOVTpv2mVkkQy6xgbi9Nmi
         9X8gc5MhXm64dBQ9vZjIjz93wgFGQlOUHU9Jbpw9dWRWEstKReQ0zsadBneqImlQ7+GA
         GbwTEUuVx9pmDVNjq4F0uwfWKY8BsycCnOCxsp7T3vxqqI9AJb3vbOr352ri16aXYIBI
         qcrA==
X-Gm-Message-State: AB4q+uFEU16Ql+nJjtlPy2/svd0DAKghaBW0yZrcH9D73VzMhQ9Y/lmw
	V9dv3l36cADbY9azUWammUWefB5dpMFcLmQEIly3WseGvZgE4XsmAX71Hsni
X-Gm-Gg: AZFdTZdPNDWV5trdtIMk9XL3pyIivylSj2P6aktMGx6Quq/XyJPBdtO7B8CIVxZkSW/
	XuZ96doDcqUUqgr3b23Nm0s4UkcH4DKwUikMaUe2fta/RWjplbej47M8+aP4I75Q9KeoHYWcQn/
	OUbx/bOt69nqXGJDUVHLOSqaaBpXb5DoLNH+DyWSYwwk5J4qa7vwGitNxZH+c+w6cFDWtG8/qqp
	AUOahvh3jSA7DwDTmhpKJlavnpuvVQ8xisd7D9dxxEKz3d/HPrjFOrgcFhILtuUzJ6kLDwP3P23
	E0TFGNXcVsOur5DEe/1cawvVsI6Wt3P3OU0Ev4sAd/1qXi73Q/VuKH2lkF3lM2xtRY7F7cvgAdM
	gwlQNimI/SAZdKNnix6ggAQidT4nZ2nXIcrLq3FzqN6Q1srEFRkMRmuxy565LVPhTneUDheNrrT
	NyQI4P9wGY9Z6LWBP0Gp9JC8G8ODOkJ/VgBiCeO5krZKaiZwY7vN52f9bBc7SWrvkr7KDrRqBam
	Hrcr9YFsriAiMRJCppF6Xsq5CDtHw4HkG99l78Jl9V2d902gXalgXxDZYZm3qTrWJjR0B9NSQYA
	jyqsx9Zc5+YtPbWOLWdwk8dX5biulmRDNwPdTZ4IjwV9ZxhrBjMixZZXiTtJ5gI=
X-Received: by 2002:a05:7300:6dac:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38a72598f99mr8640045eec.8.1797621382190;
        Fri, 18 Dec 2026 11:16:22 -0800 (PST)
Received: from github.com ([20.169.101.201])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm34683057eec.27.2026.12.18.11.16.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:16:21 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
References:
 <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
Subject: Re: [PATCH mptcp-net v6 00/15] mptcp: pm: userspace: properly deal
 with the ID0 case
Message-ID: <afdcbdf0-2c95-4643-dceb-a1503bdaee34@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 18 Dec 2026 19:16:21 +0000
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
- Perf: Unstable: regression:sched-bbr(9) regression:sched-bidir =
regression:sched-loss regression:sched-rmem(4) regression:sched-rr =
regression:sched-serverlim validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  (2 =
improvements, 76 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/50360686182

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/41da7d960415
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1248364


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
