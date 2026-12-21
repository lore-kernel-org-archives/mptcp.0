Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875618;
	b=piInU3gLYHzn2T1OvTBH8+c3vHgZpOkxgT4Mb4wsYzO3+9QOwW6n7ZFsB2biokGkS/Hp
	 pX5MZ9xAb24SGLjg9cEVg8Uzu85AKekOtaCFkqfYh6r5SSfp2xZ4bJm4uzCItyoI0q1xZ
	 7zckhLLRSvfgZhreC63e0lg6p9/yPHyd/i7l32VG4SVEhO+AKzKusF9uMEqJW8auo1vk0
	 fIA/oIIyEa0HqpypqlAgX5s0RLlkW4yzsw+l7Ksd9cxZVUsMw83PSqy8iT0ULWn3fkLVt
	 Cq/T/deEoXWTJ8I06oAELW4xB8B9bHpjUsgYW8070iXiX/9XiSixqfuTDw+CRKT8u0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=Db82rLn3JjVQczGf03FicDjQUIGp5Yw09ZFpQkH1E3I=;
	b=EQPIOSMLu/UR5arUKv5nuJ5xXcyI1YmnrWQJy+cOkJxA9GAfM1TF5pWfRp61cp23s/j4
	 nCi18tc6BEgJtDEvMVtCsYFzBzuqGK/BXJGAyIz10zgH8Q2DJP4BNpugiNMAMfQf4Lr+Y
	 eivC/xlCPbpXt7Fjp/EGv+3Q7Jdz9l++BbKlaYILhCEPe4/jJCFP9XR9o8oepKAw6RYjm
	 nhsROA9xwebhiNDteVIGhQXPBErXXb6tz6A/IrapNT9wXX7lAA3iafSu1RK9GsnfdfG9h
	 5WMFoGRZbcVuPj0gc0yDPwJvHZHvClgtEkjc1RHTrGM+fLkdZ+oiRcS1lc5Ykoc1Ijw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F51s4G0f;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A473606C890
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 17:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A473606C890
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F51s4G0f
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55f5dd35dd8so44231971cf.2
        for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 09:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797875617; x=1798480417; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Db82rLn3JjVQczGf03FicDjQUIGp5Yw09ZFpQkH1E3I=;
        b=F51s4G0fTkZzoJ6uQZlOKAsr/HCsq6MvtmKCclrqeiwfsnVevl6FC1gguR/HNpoQ0G
         pC+Nd0h20PvaUlV22+TNtxcqet9njUAuChsZthvaiCfg6RpR+/h9n9APp5wtge39Kruy
         so94Ohsf2Gwq6rzjdxXAjKbvfGSJwR5sAj1p5aPHzvowoRE4vPmYmYxc2S/vleu/9TOx
         X7LfkezKYe0Hcw+hw+G8KyUJHBXU/XJw8DXlyBMhDq35VMWFzB7CBelV/9TxmCbq++3m
         FOZS9nYBAdtNW0jAuhSKRBwa4eBTYNlzWt1ismuTYCro3L2ck+4ulFrnrth+EaN9YYQu
         5I7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875617; x=1798480417;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Db82rLn3JjVQczGf03FicDjQUIGp5Yw09ZFpQkH1E3I=;
        b=myS0te5R4iGjbCVflC/TdIep8VFiEkzB1/rZtJjPmjSLGLMM3uXtaisR9EOfwCY/Jw
         rRUUb9qBSCg3Oo+kDvKtAkMmEa4gRQLVwDFOmZi91EYdpc8JaXrQODJgeqcrsGHOpPjw
         r8bIMveAgYSMBV7LjQbFX8L4bmijAhAf2UAIyDr3DuEXYLzfVkYN1BZ4WkloHPIAHMCJ
         1wfw9ct3dcRgFuUvK8mdwVu87rzHINM++wuS8IfH5fMrKuWBPLJNbzzfo246aqyrDonm
         5HfzTYDx5XowHvQkNn+scX1W9MOJEvRtF4K9q/jr4+a7M5tdHr6TLPoUSH0saRNPa3o2
         8Alw==
X-Gm-Message-State: AB4q+uHe7WokPJSAv6JktkuxgZHg8KE4/vyVyqfcXbEF6qYQ66urVBjG
	HGeXV06wVzuLqHL/6/OOfWzVETJZEWGGtneNDdYh9Qw4b2ME6pjCyMw=
X-Gm-Gg: AZFdTZc1qHRSYWeAozO4UY1arOWMT9l4AoXHkGv1SlVQ4bVn2cYAYGuaL4PkIt8s5U/
	UK+PS0sEUj559Nf4ydIgzGbsIKuJkui9V0doBsmvGyNXkCvzlFvRCDDvw1iOArHt8lT9hlG3ySq
	p4EXSxxJ5G+HSo26/hCFu6FTs6ehskD7WUKrb7UL5xUIad1G7GW41Sv6UHfsWFAFaGkM6Tp4aJH
	pSjDw3YHbWIoAi+gbAaI1G4rqgN+T7P97VYdUSe9znZduOre6QxgwQSQhz8Xjxh0CEUYmlUHgod
	1CpKxL4+Pfxs8aj9PM2PRej+aRQkX8XfndCdty205t14iCNwCAtwB86pUz9ILe3AhImNQFfq/KW
	Y0oiD5vF0aBjGMQ2zbiw6xkHLzKnXZJNAWrtJJLqsrwEkhy4bEm14Nc2R2CuPfnEgHzMRJ8Q7wU
	tUXcEVs9uvYJLgmk1yKwHWb4mW1A4BhuDJgdqipOJPOK0j8oGslPVHwZ3nW0SAu15ZvIXswK5Ai
	8GDxToUFPgcBbhHRXKctM23fUlzsuPqrOT8ZM06euo8neX/mrgwlLEdBvAGjdPrcGBGarvcyoBp
	1phIqKTxNEXVVHlhWZjWEiEnm7DwxXoKxtIfmtbrjKV+TfIGky3xQj0nzZwNgUAM2g==
X-Received: by 2002:a05:622b:15a:b0:560:796f:52df with SMTP id d75a77b69052e-560796f54d0mr68423311cf.60.1797875617529;
        Mon, 21 Dec 2026 09:53:37 -0800 (PST)
Received: from github.com ([172.203.254.210])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a42bb6csm68902001cf.0.2026.12.21.09.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:53:37 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Sergio <alb@metnir.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261221-mptcp-pm-add-addr-timer-done-v1-1-bdf5072c3267@metnir.com>
References:
 <20261221-mptcp-pm-add-addr-timer-done-v1-1-bdf5072c3267@metnir.com>
Subject: Re: [PATCH mptcp-net] mptcp: pm: fix ADD_ADDR timer marked done
 while re-armed
Message-ID: <ef48fef7-9a76-eaff-1a0f-d22bcd358491@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 17:53:36 +0000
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

Hi Sergio,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline(5) regression:sched-bbr(4) =
regression:sched-bidir(4) regression:sched-loss(5) regression:sched-serverl=
im(3) validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  (4 improvements, 113 new=
 outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-nex=
t/actions/runs/50853267528

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/f108b471bb=
43
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1250496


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
