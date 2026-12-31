Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714854;
	b=TIKjBINfcgL+nUJ1TJo+LZoOZEYB9n2spWHs/EOhSlMhAy9ckGo7Yzc6Fiw37OqLLnWH
	 mpUc5QxxeFcUEI/3dV1ii7V7IRva4FQ2+fop3+PXjYJdccIM1IoFwnIU0iPb2wm570dFG
	 TF34xyCMcfIPWRsx/hZXTxAk5psNm01oJDEW2zAtZ62HAnP6+QoDFa2PlbUDE344uos/a
	 My7T2ev70ik728RGnpeiOxXBu5GszB2x0vhlPGyblHLXiYHg6iLaTwJLk6hURo3aAy3l7
	 +6R7gWirgKOkLRpkZ2M3zqPvZS+VoRVAqrmBMgW8zbptZ3Ko3OvRf4p3i0wjzrbXrSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=IZ364qFkQ7zAYuKO4PwbqAIZOlDFCusRcmM37VcfwTk=;
	b=zh+8LyZt46pROZ3vebTsClzwjDllh3as+k4VW8B8OHoMOwpAoCr+DTfHE+S3pF49PG6C
	 QHtIDVx3cZXaPcUqeWHqCTzY3Aid/YabE/cBWThP5ksheT6FZW3gqhL1JP0MP0AaCXEhj
	 1uydjaq9+WtBb3b/SHHFU2M8iq8qSjflyyGSqM3SG50tK2csPVfl5C8eLM8LPw3GotjL3
	 T9ckOstXpd/lx7LTddRdnsn2JiW+PCIUrsCQlXm0jSspsoivr+cdrFsAmg3F5k8x4CRvt
	 XVncbUP15Dy4/mJKgeDejcEV2SDsuo5RAA2Az2yCxo9+xu2IaNBw77Uud/QeK8uUX6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6g6k2hb;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120B0606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 11:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 120B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6g6k2hb
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so1550183a91.0
        for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 03:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714853; x=1799319653; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IZ364qFkQ7zAYuKO4PwbqAIZOlDFCusRcmM37VcfwTk=;
        b=B6g6k2hb7szV6+O57EaFYRb5FeRuiSb7KGAgayUl4VxwbkwCYa6mi53cxaRVCoAOin
         YQ/aCIY8ZDr40TjS/TMllSYVeJ1JcG6m9hIPjtMQF5HBcoIDof/jpCcd9G97ge7Vmi2f
         fapSvxKQxulDpWo8wdGBkzlvASoyx/yj2S5xW/tH9UA6ZIPMm6by5YextAUTGVtMe7Yo
         LbJuCHh4T5mmUAJEtuAbZ2mJATkvwPuTSEx0woTUXsgDULshV2RmMtaJ4Kj8c66wuJ2w
         YXRvGXaXpm0vJ2h/DPkFZVKNw1dKmHXQbo0Ke6BM8umUx8VffpQxz06xZZv3v00OkIAY
         A37w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714853; x=1799319653;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IZ364qFkQ7zAYuKO4PwbqAIZOlDFCusRcmM37VcfwTk=;
        b=TN7Ds3G1UMOnM6zxlbemEKXbrZSn3e8gJZdofUo6S6vRE83UZ5M3sbs5KC6sVLZDCm
         PVbSNVyQmWswMfROTJA/gGHvlZ4oKOuqAdEcT63pspiFZpyRVLlxYWYa49YHGF/+lkO1
         axCO188sZaDm/M3AIdu4r7e+JZKaEN/Y3qTv5coNGk6EId6rA+pp7LapqU7rVaIcw382
         A8S6LCQ9CnZ+/GLwx6sya5ToJlKOhFiBftS96/GJj2YejSTeAt/dkEXSFmRswTIp5X66
         jQB5C+NUTC0P10bXYy9N5BQKIM7erXOwwMvoanJN74OXmdcGbI+3ndL551FdyaA+5IdU
         JClw==
X-Gm-Message-State: AB4q+uGR5wDh1gi4p3OJCN1Tbpybpi3Eq1GD2/RYqoOnlLQ/DeRPezf5
	Efrujbkb510zACG0oIJvjAGR8/rKai7OWYRNdFTWqvu3uClDVck6MKt53rmN
X-Gm-Gg: AZFdTZcos2bkntmWFBW1MfuiodM0RQOgSPFekG9UB8QjAJNbyOL9sVnfVPfal/DJN4+
	iVMo6chLGAyj8DNzcD+nBZg0K/YdsPf8B5Wa06F7Pj7G35SHARuXqgwc/j3t+sIJGUTX9lo4Kh+
	yqxgvwiDLV9eNjof7AJIzTmMB7wP45mvdWaScKH5iL0XYSwsT/8X3nIjC/M4MI6BrNrEwlCqoSs
	BXhSYKE/sjY+/cCe2AxX1HO90t/88Nju6hth4Az8Y2YMSQ3HYhz0zPxxLB+KkD9UYPZd4j5zQLy
	J9JjQdUMwUnXYNo9Z+a5aHww43sJ/NXBi70/lAgWESPALBeO3aFj4J8e7FgdAReLYbkPiIB3Vu4
	0sWWMDmqSe9iz/XXtZXlFGPifEphfvQyJtQH7iwCDr54LXo6a2904Z9cGwP5+lto5q7l0vWaj91
	NDUOtzs71VoqMmw3FLP+4tDH2UgYB2emCbbcDaxHjJ3e1VBPE0HmZOAMyjK6xuuH1myUqaBgoeL
	Opc44sNA14TXJGE1sVznvfKgxMS+TAd0vZBuJsp/IigqhQcF5fr0jEz8KIPLqf2Xm6m2BXwCM+u
	FExSv4+0CoHeeREPFaX+Ny3Qpo4FoNpZ7g0MLN7VuA4FzW0gVfV/bCur2fLz
X-Received: by 2002:a17:90a:c10f:b0:3bb:f26d:4b56 with SMTP id 98e67ed59e1d1-3bbf26d4c06mr19737585a91.13.1798714853082;
        Thu, 31 Dec 2026 03:00:53 -0800 (PST)
Received: from github.com ([20.3.85.219])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcbda8ac21sm7770188a91.1.2026.12.31.03.00.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:00:52 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: =?UTF-8?Q?Ricardo_B=2E_Marli=C3=A8re?= <ricardo@marliere.net>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261231-selftests-net-mptcp-diag_listeners-v2-1-98a3b5511f28@marliere.net>
References:
 <20261231-selftests-net-mptcp-diag_listeners-v2-1-98a3b5511f28@marliere.net>
Subject: Re: [PATCH v2] selftests: mptcp: diag: Wait for all listeners
Message-ID: <66972f5e-be2a-080b-22fe-b30e960cd455@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 31 Dec 2026 11:00:51 +0000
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

Hi Ricardo,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: error:sched-mem-pressure regression:sched-baseline(4) =
regression:sched-bbr(6) regression:sched-clientlim regression:sched-loss(4)=
 regression:sched-mem-pressure regression:sched-rmem regression:sched-rr(7)=
 regression:sched-serverlim(4) =E2=9A=A0=EF=B8=8F  (8 improvements, 83 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/52945764081

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/1bc7f6b693=
ab
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1257758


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
