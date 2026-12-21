Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797886829;
	b=3/g98XJu+0BISvtNSiLh022MtAqXEQ/hYE4ITBxDeynC8QtoPrT0zuOJqYFQgHOdYz2Y
	 8F6I52E8a0KaxVOy1xz8/hkhWCuA3LxqHih/XB97aQy/lfNmhODHmZswBG0utEyqmIEWm
	 wUqFoWRlFI0f8ZqqiPnxgQSpGov3Xfgjyx1aoQalSoptvlUcf1GPgq5sj8zHzPyX3mgGt
	 /td58WgiGx4d2A2Tu70Ze6CSGm3zZuTOmqcuVbQZfIgqoQJRXhuLZ1z36kutLjGSu3Hv9
	 sjK9DXcmLGq9QhkyC3OmOnmbYLnMkFpdElSU/AXrj2fmGvm4edTlE0nyq8aterB3SRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Vf3HIhu9e8F1OSpdqgbyNy5Bf3uIv8FXhG3tOrnjyak=;
	b=KSez9V+Q3SZi8cyRF3B1mkQM79rAEAX/ksbCLgpphay+y4HTKdMHbFmnEdlEXwbEu8gF
	 Tk3o6j5xibL60lxgN5bByRkZKow5f9xqLZYCDm4D/vL44I+nBLblA8bag8NFqAfAFmkDL
	 2pQh9YwuNQBslENStr4wL9w8w56mn2EaeEw/qMINpPB9aN6RRDSE0BuYGyeezwJ9vhjEL
	 2+sEw+MrW6Yvcd4vu7giZYwYDBzRaDM4imXvdXG2xSfCf1lNh3KLE5h/1k7Njo8P/FvQs
	 aNHbfLZYS6TkCC74mowe9ThcJo7D1IvjajmZie1CdRpIYkP8Jb+CFzUxAqgrRuLuZ9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKbRlP7L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39983606A330
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 21:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39983606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKbRlP7L
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso75764a12.2
        for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 13:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797886827; cv=none;
        d=google.com; s=arc-20260327;
        b=dIj1D44LWcIW3jlxvPFPQjyBe56lXxRe/zDxJ7pwUaFQcQtaHivQyCQUW5b68sOSBR
         eL1NA2MPGNFFmG0Q1kaanfftSP+VmRKbL68iR1ddvoSMJHhf1TVfI1D8XyS6GYLkUya0
         FAqpfiMnNYpvO4JGgi89zMaDHcYICrk5i2Wq3TF0ZJTwsjHf8Z2hTQU9yrerdGxrORL1
         VoQ64YmfZprOrnUvToDXw3MCBiL6P6HdmEGvI9vp5f4eG7WSbPGNeIBA3fXikgabmB/2
         ZI7X8hTBub1d8bausgUHjybYDnhJgth2Nmi1LUzgoxDgHybtVXRaAaVSD5CPNu6oU/tk
         KH/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vf3HIhu9e8F1OSpdqgbyNy5Bf3uIv8FXhG3tOrnjyak=;
        fh=YbvrvTPFytT2fVEuOKGqqjxnOEZMC+jtDn/q6mnM2Ho=;
        b=npnX6ilGNyR90xuCKZlDLguW620lGOE7+cF4WYnoFHHuUmhs7H5q9RFfHAy12b0zFx
         XlRrhhgIddxYWTsG9pBGOQQhxlWDXTJ6ilCSKizIFWuoTCn+BaB6kKgrFZnNC6xXdYtK
         RyL0ri6HO/9KFzbkQ/r8AFvndH+EzVaDQ+vh/vQMTHE5QShsRoit0y2Fd6zdyY3obl5P
         2LjuLK97WsIxfif/RyASfSJXmNLpKWVPtNXXTVOORG+ao7wZ9awff0omMdNrfSBAfdt0
         pM892ZQAnnVenNYh+bXgJA4WcV7OoKFK0kA3JrDXhXlQN5uUJeHrkFaS+FatcQ2oBIt+
         CZuw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797886827; x=1798491627; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vf3HIhu9e8F1OSpdqgbyNy5Bf3uIv8FXhG3tOrnjyak=;
        b=bKbRlP7LNlbqC3dmvV0NYatG5Xqif5/GNEkY0Cr85NMj8mXwABzxdIeq00nZkHbL8G
         UbEdyvyx/SrCiTX8g96L5EuZC8nL1e0fB9oWn/GtrWcLKyldRAibb/gNXi+hD9ncIYIu
         NarRpPqO6BaJS5lzLjhdud9c0Zep6B/258szIn+aMkqwI2HCDE25V6QRNitLLETkCPHO
         Op+2qPv8H3T4wP/80AEMb7y0zGTEtA3+mILPyWTENmOltvUHAV7W9AxeOIyPaa/zy8EX
         Jfye2rSJ8ZoBF0CfZx9QlSWo1+Qfd/4u4ZyrvFnmj4NmzOrjpsEdIyellVDF3wCgf47p
         9D6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886827; x=1798491627;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vf3HIhu9e8F1OSpdqgbyNy5Bf3uIv8FXhG3tOrnjyak=;
        b=Z4hVLAfp2GLS0lzkWf3gz+SwAs6yzhD7sFTpFIVc2bnwAYu+b69ht9cC+qajo6jubM
         Hg4vhIqtEbq1C1JNtRppIVYVrd+lde187TVzSziE5nefZVQrOC+se2gVXMGS02mYcYlZ
         j3nAX/1g3Q5s/1SJqzw8VIdqJtwdKDeQuZLdAvZSMx0vmjOzCqRmj5y9JgBT8jtXW6tb
         l5dBRBexpBHQGiKsRNdtY4RoVGPKglF/0XkIQLgiHTYXhTTH45hk1aM2x/rk5enGox12
         pfhsjXX/ihdJatykZF1FV4bXzXT2CqWI244RzsRWMM70Ti6Lz5efau3p/SYoQCu5jFJ4
         QfLg==
X-Forwarded-Encrypted: i=1; AL+hErEG//GyT2OScvij2MuRWFUStdGkkSX1JT94iJG53JYWDg/CHYiwvar8ae+d0zwUadZE26AaZQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGJ11D+luOQ2+WaoKevJWF+V7Ttdl185b8QkkgWc8fD9MVdiq2Q
	ah6EtrQWAVaFmrHQUlsBNaoYjwJcaHINNWJdAjPtOfDGeYaezn7mY9FdbReQ5UDvWvDjEbITFiC
	VuExUKkCTlOTUwcFqGD/t5nZK8BOUSAw=
X-Gm-Gg: AZFdTZdFYagPsaYE4f2xjpcTnSjZctfnZnCVrHD8H9ntcMv96djZriDecLZq3P6L2Ef
	kPKwZ5fxpAF/jL/DMDZnyYtAodVoaQmbLgocPhYHGmdgXbe/xtEvQE/KYt3BQZZ3VshcIU6SVRR
	5fTgd/D8pr1bWNF15Dvcmhx9z0+aMc+c6MeTYy6rPspIGdLHa2uL67Aw+pQNQStUPIiANmW2u+u
	oL3UpcN3wsXz/uecJKa6HT2tREd0odk6JzIYEWM92XFwePSErWqtSGzKPAwsz0uZL2BSxu7ZgsM
	IbUcM/5XQdjSpfGz3FU1iEwiKs8uCe9kozYk+xtw2DcdxQAVwGRxesnefdAUYtg/7QWRp5F0xXw
	YSqmJS+DSZVTMBTD3sCnFxCmGcs05f44mmgnOMGq2U5+qNJ30C6iPw8iC2umrlkyfc1GtRcr3Z0
	Q7Y3IRJvsZyJK6UTcQZAuoUhV+nZc03eO18Jt1wUA=
X-Received: by 2002:a05:6402:cd89:10b0:6ca:e1c7:2d46 with SMTP id
 4fb4d7f45d1cf-6ce613e3245mr3061096a12.3.1797886827403; Mon, 21 Dec 2026
 13:00:27 -0800 (PST)
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217194500.1004935-1-matthewmckeever767@gmail.com> <179788333568.3133.10360915352910642841@kernel.org>
In-Reply-To: <179788333568.3133.10360915352910642841@kernel.org>
From: Matt McKeever <matthewmckeever767@gmail.com>
Date: Mon, 21 Dec 2026 15:59:50 -0500
X-Gm-Features: Aa3M54pjCB3_EyPHGJZJP09U5j6nbUZC-xAZWobGWfBMkeXu8JzGnVghT2eGGcU
Message-ID: <CAHemDTs4e=6mdJuUb1CtnDwr_L7jr6sTi1-cVt=YUXcJf9hWnA@mail.gmail.com>
Subject: Re: [PATCH mptcp-net] mptcp: diag: do not dump a released subflow context
To: netdev-bot+sashiko@kernel.org
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, dcaratti@redhat.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 3:02=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
> Could the re-check test which ULP is attached instead of only testing for
> NULL? One option is to compare inet_csk(sk)->icsk_ulp_ops->get_info with
> subflow_get_info. Another is to also require sk_is_mptcp(sk), since
> subflow_ulp_fallback() clears is_mptcp.

I don't think the fallback case is reachable from diag: the child stays
locked from sk_clone_lock() until tcp_child_process(), and
inet_sk_diag_fill() goes through tcp_get_info() (lock_sock_fast())
before tcp_diag_get_aux() reads icsk_ulp_ops, so the dump only sees the
ops after the fallback has reset them. I also could not trigger it with
delays added on both sides.

However, the stricter check is cheap and does not depend on that, so I will
send a v2 comparing get_info as suggested.

pw-bot: cr
