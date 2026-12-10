Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890100;
	b=p4GHdiAJAnaWntR6fuWAbQjyalpY+4HY6hTquGV88O7IKNm7UT9gcrN5ZGjfVd32kigI
	 xtsqq6bb9AwfbHuxPzyz9CAlNytWvzYfNad1Snrq9il06THEwA4L4OzqnfrrHskkBT2pL
	 PBaWifDiDWuBB2MPYD5MeEg2qflyPHD6pv6JL/+vBxXCeY2PZATKLkJ8ZeP1AB8UXGwW7
	 YKJoMJijPc1mLqsmdlBnZWZmuMARvllSZWDcb6tS2nDij0ScWwK3bDksJQQKaDlgTRJWA
	 gnia1yHrwGZvO4QnWkxgQRQo/nGAr9qRtwDFq7TApKjVwwn2kQ3Mm6S42YGZpEnljYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=xyhBGm0Tf7Ai3KE0IhqK58xnl7bvwtVePbKqzjYEeHc=;
	b=rDq0oEb3usOe49y+DGdDX1El4IiVU9w+IfUSV5YB4dAshvhfQUAHWNiI11xWkLKJGy0d
	 S2pUpg4AD/l3tGpnjd0pv7atMJaWhTo5mA3LvL2ncO/1aeVTMDC2S1xPf1VrnmCKMv9WS
	 lfui9SZ6iJTEzxsV47rUyqj/Cmd/88anksUoXzRo8ImdmOMWANBLf4m9RWNcEAhmvrzRt
	 uCk9icycFBWr1GACrojxLFBp642nFjZdFy0dUUDnU5Na4vz6SvzQUKfM7O0t1zC5oFdcN
	 /53fWKJj2bauE2Oz/NbrEJxdYGqP9Via1rdvkD4uMGDpLgLiamjPpzLfq7sl+EvVplw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZLbNhgm;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DB3606A331
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 08:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DB3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZLbNhgm
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1239412a91.2
        for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 00:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890099; x=1797494899; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xyhBGm0Tf7Ai3KE0IhqK58xnl7bvwtVePbKqzjYEeHc=;
        b=WZLbNhgmUrgoZhfBesL8xVd3MwL60PJNXl9cbYrSAN2dws1g+NIVzgLIgtuucgeopI
         Xv+rwYRTdYwaHpT5TWJJDWQYHUUwsy8tYn0e6nC7w+IacFthoSaEMOJ+L+eOxgmCBpcX
         L7Xpfu4pXeMQNze1vt32xXuYKbiP7M/ZGVR1dhoqBtbxVyxR1vauLc/EqSyYnLYMnich
         mvqsfKoWnIY429c1CbWdXS4DK/CoeGZkW2xntXuAZYu8OICKzOy2TIignPnjEFm4sW7j
         FuYTnim3EEVu4XbMN907YbsLueQDGKUmXoXsi7iATI3ZfS3BD00NkLPW5Xc5ygXvEDVI
         g4og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890099; x=1797494899;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyhBGm0Tf7Ai3KE0IhqK58xnl7bvwtVePbKqzjYEeHc=;
        b=MvP2dFe/HbTsM5m/v+zBbIIrfvdcYo2ZoKPM3hq+bApyllfqvw+ZnQLW4sec+eQcU1
         PAuQ/uY1tR1cPMovUf7r2U+7rIw3yUc+rOiDxPrJpHsvlD0aahxaZ0LC/gmJ3osUDKd0
         oX2Gf0hzDMd5yqkwUk5MuaR6jfy9xAMe4VIS0YF+lw3+GAHFU2XWEhUgcn6CaXCZUvgU
         zjWAFvfbkjBXcu1ekZTBog400tR0gNAuWWqRpL3ArGz8IMCioQliKos7PHWJsmkNdxLq
         DQH0llHotZJ8eog5rfx2zayp/C+LBftUecBhFGChRlf+rwYkdG+xknbWAebmpAum6SOc
         M/ng==
X-Gm-Message-State: AB4q+uHgYLIFzQldG5NKEgtullcK4cueqeOG9BQPeBlg+YXRLw8QcFp0
	hZqb65YdxEPfoerlR7thJkPY/9OnQa159xpg0hm/xN+veEebaIzLAjcdHjsN
X-Gm-Gg: AZFdTZdF+YHgdbDicZzEXVnzhsGGCJM0ctks0JncIedNyWQxDgdz/VnifI5CLtqjqPZ
	/3G3HcfbfYtIZKJJmE1dfxy/T2khDLH5Ma4NhjCQP99SfsVnvD8NM1Sym/PeSpdQk5rI9AXNLF1
	QA/0mKRREIkdmcU3WubqKdAo/6NzPCrhqXvxlrHrrihYXOELqpgWix6D3i5V7uSsWyWOX5HHhJ1
	DHdFFjN7BAueTuWgwDm44CidLhwvbhv3ZQAjA7uGasOlB8pCZtbXxjxtv+/l8miD2m1cvCz3kbP
	ziP2sGkcZ4NWZ/xbM7j7OX+/D7eAHzUUQa1vVkzoPV8P4smI+VaLqsGdo3c3VruNMlR3jPSNDaZ
	QgVv1g53hR1413ncGU/1oey6C5z05jtAch/LnWvB9Se+wd+b525Ue9dlARpv6LCyfxpfkvDSwPg
	JYMrM51OPo+D2ytp6qWpj8IPXQYpE8Z4Zm2R8fKc5eV0rTpMNxAK7StrdhqxXw+eEtoAEdpacw2
	wd4sTFJRwUAdoP62YgDu2KR5EHzI/hDmXU70fRKQdWw7wQcN3gV7cz08AcklFbhjL8y5+HjQmrQ
	hnM7GEUPVPX5xPrHgJLpsc2py9E22aG5QmNoncs=
X-Received: by 2002:a17:90b:580c:b0:3b3:c44b:b779 with SMTP id 98e67ed59e1d1-3b86f53054amr5222143a91.46.1796890099428;
        Thu, 10 Dec 2026 00:08:19 -0800 (PST)
Received: from github.com ([20.169.75.46])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40a6b7sm2961808a91.12.2026.12.10.00.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:08:18 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1796884991.git.tanggeliang@kylinos.cn>
References: <cover.1796884991.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next v16 00/12] mptcp: add MSG_ZEROCOPY support
Message-ID: <5a82fe44-6177-6e18-9567-954d907d649d@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 10 Dec 2026 08:08:18 +0000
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

- KVM Validation: normal (except selftest_mptcp_join): Unstable: 1 failed =
test(s): packetdrill_regressions =E2=9A=A0=EF=B8=8F=20
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Unstable: 1 failed =
test(s): packetdrill_regressions =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: error:sched-mem-pressure regression:sched-loss(7) =
regression:sched-rmem(8) regression:sched-rr(3) regression:sched-serverlim(=
2) validation:sched-loss =E2=9A=A0=EF=B8=8F  (5 improvements, 86 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/48492573993

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/a2f4078d57=
99
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1237874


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
