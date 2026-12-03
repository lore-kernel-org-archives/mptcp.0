Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296206;
	b=CxrALECwAAPvl5sN60vVCSPcvt7nTlD1ztM9baHtiKxegZpKRG2A1sxNa5nDYdbLrlNW
	 lFNzFvIYROnfayzC6wyEYDcHiGWT6swvuQfvG9UvvaBo8dyqqWApHSkOuw3m/hx0GV7OY
	 ic5e+ktoBIzY/7f0/8NQV12szhQFsjLoQ4OZG7o8qqfZuY+/28WnS/bu3oyAArv4X8DgI
	 cIyzrt0pU/9CGvHtV4Rm/SnkRuUWx1Aovi7cvL9J+0F+bLrqRplwvIBfr+Q3NK+qy49dQ
	 W7/VqD6QOvoyUGrAKa6Ekne7BOWinXlxojYZAY5L5iXkwSfe7THCadlMUYyVRPHFJkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Dej5ubgooSI1IseWZCdcvxY/7Edv5kwilnhVC3FQ5Kw=;
	b=KYe3nX8ACbkmrtuM1So6T606kAWrkukrSL7uy2IMTn7SiCS2JeHNDbi/zfH+C8CgFBCA
	 CzUHhl/BdmkYKMrU3h45G5ZIrnw0AedMPWJ/JDQHQBlR5T5Q19iKljdDTbWS/OCoTaqVI
	 jKWqK+1HUjbcfAWnBHL7eX6tHaQXz8bTxjiX0juWT/55kejTAc9VeJXLlA6OxSwbR4Fv1
	 SXdyoNhweEJ+kyqD/J3QnV3oDn/6W0CtP5yzUktgWf39sFdv33Hc0ezsylICZ0kiw/A9v
	 P2C9PLwbgkCW7u4D/x7PlSw/dVMzsWcPeETH9Ku4kBy3IC1rREFSQi8j4dPRCUbSPxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I+zIHgXm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533DF606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 11:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533DF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I+zIHgXm
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2e9ae391a05so6367395ad.1
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 03:10:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796296205; cv=none;
        d=google.com; s=arc-20260327;
        b=CTUastxGeYCrldkqOKcrxMi/FxLYdijSHdaGXYK6ST/ldEG9YhmaVzcZo46faX0/Cg
         iWKZdVsMFgyInLgC3pJngAIa8X1y7W2avu6vsBzizawCWsRQFeNauC4FiCE/QtOdz1/O
         nfsOOUCwIXUfSDFSt4k4yy0uXtr9X5Sxp7DgMlCw2UDAErJHgGlbuRWmKPOKl9MK60iJ
         aGSJlqxunqsOkGtTOuG7htHspszDt/fxK/ijcBAll4iSiqSM+pWoOuIgz+1kHmKm/S2z
         eaypyQZEWr+9DmgLcLTceDCK9//v5xldggZAq83XkFVob6GpBni0Smt+Rl2TsV5gc8t+
         rx4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Dej5ubgooSI1IseWZCdcvxY/7Edv5kwilnhVC3FQ5Kw=;
        fh=ta3oWJNUUOGDBubb9ZsHOPUNokkPfzxKTkR8JEtaNGw=;
        b=sdU9AUR+/Y66XrAvZgQY4A+I8TWeos/OcmnKOcbWkgGfxXHe48oSaXIlNIt6dB5EV+
         cVPLP4vjqRrRx3Qr0n+FVO0mBFPgibwh0ts6q9gHOPMcGf7fajy/hVY9zJi/JTampT9u
         RY5KZdwbTVWvIQp+JPJ9BPvSlZs3DkApk6G/oq5rQEpkHcW9Vg7cz3uGtlr2xi8o2/42
         FvOZGRNVwB+cfGGpCpoWG8nyseblK9xdqN0MN8jpoI8/ZTwczdJGxwUzxrYtE3O0rM0l
         InIaHWm0n88IdZYGClplNlaVO0c6nNZK9zQ/G+lJSF6jeZZMezLX90rNLZwqzd+amoKI
         t+6Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296205; x=1796901005; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dej5ubgooSI1IseWZCdcvxY/7Edv5kwilnhVC3FQ5Kw=;
        b=I+zIHgXmsFkpBn1fR5mTbACQGBBzxTCY2vj0ymbY59N3ikb3NmdfNTJKAHPMv9osRz
         tzsmsjte/X6R/Y0ZrWKm2vRTpUren6KmK5gkCvxzxq9RW1Mq4ssFqaXGY731eD9VkLVY
         YSA82N1M4oKnyAPLGkzr1960pZIQrMd1/IbWgbH3I4c7GPBfK1VDw3VgmVzJRUpKCQZO
         C35wVEQJsv74YVX3bf7Nn7tMKJCtLYM5i4x4Xr28RexJR0Q/NSzzM9mOGjzFrkc9En2C
         DeR0U5fkZz7i9F5JX7a4s2HwcfrOpdcJT8VVbtcftDgXObZ4BN2BMiiaORjXYkQorYwW
         N69Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296205; x=1796901005;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dej5ubgooSI1IseWZCdcvxY/7Edv5kwilnhVC3FQ5Kw=;
        b=fsGb82ZgZ7A81LIHDp3aBqa6qXXqySkLhbWs6DIyfnIiaaoemEfI16rXjDjh2PwZnQ
         OYR15T4ZsVCvd64+x6S/HWuhjsM3WX2SMI2X5vO+u7vhBEhGFQyxCe4GwOIoMSqHN0S9
         QFLkvu8NuiO1PxRqMvuSWBbz6r5fb5DL3gLx7/uwjNEIXLxNvnV/71q8Htwa1otXebhb
         k0xAzhkxh88ekF3WK7Iroy9D/pSSBkH3SSnEVDIwy/qnlZB5n1Bi3RpAcoItWfbIJTgq
         arChFpyO7R7Df21plZXn1MQy189vsuUWF4a4Qclk+W8AIcgMrJTEeyKA+x98kkw+3G6q
         lOaw==
X-Gm-Message-State: APuU4Z8f7C9aoYGYNI0vuqKOShhyFrW5dXEl/dSQAL1wGXDodYoQP5lx
	xWy8FrRFbXpRQjVOMIp52S4bDoU2oeHZ1emPyRJRsOG+AipOgwQpduMuDtCZmXLQKMGJHqbfSRY
	UZUcIiaAedrNJ9y3gtR6/6JpUy6/LClxOsSI6Lw4=
X-Gm-Gg: AZFdTZcTh2EY3qSgqxLIoIky5ZltFpewyXdgZfZ7uUq3mDb/stpJs913yH25D/JRRnc
	bdEjkRVxc+Y6+UfkFcZYC81IzLLuSG/uBAneGlccNtNVxDI8888LgXB+7/exjN68aIGRT5c5/t/
	fZ0/gzXRILl6FyH5l+lOVWgQmjLiW1bTOr4ggIMokfrkJySRmWAWGyi8YtOUeihnH40tf/sfldb
	0jpi6q8FchscIM8fO+BuyIJgj6cWlaQpJ+xPQqAYeaz8WQ8lYXHNB+cET5mYkT7Xg6R676+rCB+
	sSRxmghN8FmTCUyUkQV8fgrybdS2sNsEFGTWyS5WCO47EqE7p0RIvoCT91oUU2N2Y/7iC/BWEaV
	VCS0WEdma/4yUViuW1tX/U0ONMkwq31ysQy6/
X-Received: by 2002:a17:903:1905:b0:2f0:a36e:6e08 with SMTP id
 d9443c01a7336-2f197193966mr12785825ad.30.1796296205501; Thu, 03 Dec 2026
 03:10:05 -0800 (PST)
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAJC8Ox+KGGbiuBzEsQ6iCjXV-yRCkwoFqV+AcQBqCEE2XQEMtA@mail.gmail.com>
 <ac4cb5d1-60f8-446a-bbfc-6448a947c2c0@kernel.org>
In-Reply-To: <ac4cb5d1-60f8-446a-bbfc-6448a947c2c0@kernel.org>
From: =?UTF-8?B?7J207IOB66+8?= <45sangmin99@gmail.com>
Date: Thu, 3 Dec 2026 20:09:54 +0900
X-Gm-Features: Aa3M54qan1Ukbq7pjtLCp9RyAGQ3i425I2sr7-4pRUy1lHHH-tZFBCv4Eb3L438
Message-ID: <CAJC8Ox+R5U331To1UZrT2jTLnUj1LPnXfeOSANGBa_Vz2XCY4w@mail.gmail.com>
Subject: Re: [PATCH mptcp-net] mptcp: return EINVAL for send queue ioctls on
 listening sockets
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

> Did you send the patch because of the report from Sashiko on my v4? (or
> because your LLM saw it from there?)

I first heard about Sashiko's report from your reply. This came up
while I was reading through the MPTCP code with Codex to learn more
about Linux sockets.

> Here, I need this patch to silence Sashiko on my next batch, so I suggest
> adding your Co-dev-by + Signed-of-by to my patch. OK with that?

Yes, I'd be honored! I'm just getting started with kernel development,
so it means a lot to be included.

Co-developed-by: Sangmin Lee <45sangmin99@gmail.com>
Signed-off-by: Sangmin Lee <45sangmin99@gmail.com>

> (Also, I don't think that's urgent (an API detail), so need to cc stable.)

I'll follow your recommendation on the stable cc.

Thanks,
Sangmin
