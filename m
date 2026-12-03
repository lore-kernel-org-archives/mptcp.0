Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298594;
	b=MH4rA1sU46gWCJ0tJrRlekIJ+zhdk5rzKNkLWNqyZmtW0jkX6pRscESAYrUiJCKHpoWR
	 rR0fvmPKH4v+1/sGLeE7aaIfC0/AdSrKloqDtUBTWf37gst/NG2gX/N+oUqrqZPEK4UWB
	 +e4t846qSx0ZRQdbOsDUypHE6awe6jjnDnlTvI3ojejAGpDXR7Wn16aCZFpCs3wizcH4D
	 3XfM+8oyQIm1S/4rVor6B7HvH2zJ20ZdAgjIp3in8K1PKVmiIlpvvjwLjxw77cgEe2BAw
	 oQtaJM/iv2wwnP+XBFAmD/KUeei9zc5ISLsH/ehDpXJiBV4WrrBOae6g/BmcNzoV1vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=UxzXC+wCVpq65U5P6/C+nSL+KawxJHJWQRhUNyFn9Qs=;
	b=AIL4juklWa4yGH9LkBdCghsjU2GsyL1G/UVY4L04hNMlQHf9F3PRMmEGOphi9LhYeLJd
	 dOIAxyN7rQv8MbUjcJm2X6P0u5INOWmvwCyZSPm+t4N4b5BZAyVbOaGNmrbd3P9umOYzr
	 QQtmvmzdCT6egIopNwoezDXOeX8zAwGECwJtCLL25qnXIlqFY2cQs1R2aphYBG4sVq4L6
	 HgGf1KrgFPLwq2YUClZJ/jezUr6mSr+NFceMyerDBjOXOUmpq4Em6RLx0OzpAw3pKKm2j
	 q0SCgfxH6JClqw/sThSJAe7IRaHowDeCNZnI+vY9GYnZgFu63tTXLoEDZfiRO2smjWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6Dj25cq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A539606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 11:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A539606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6Dj25cq
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a07078200fso7547749b3a.2
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 03:49:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796298593; cv=none;
        d=google.com; s=arc-20260327;
        b=F1JQxIO+OacepDSTdhkQc/ZZws3hiPDUk5OW52G394vg6z28QCYlOxUvf0NKAlgNVF
         /YrCbIZ7MJtAkkJyoxUZCw1azMqu6eIYfCfNGE7vv7RZxmha4KVi+wXzEYEv8Rb2qgkC
         Asteu+SSxKXdZISwqejyjDdN5lY9v/9xXlwMUbeT3WJvfdPLtWeysIpHklExQgckYHSv
         UAxw5w/ziZfjr+IQfHc74DLi2gQlRw6/mPysZILpdDGkWRppm41NHD8r3+K+smXPxvC+
         BXxsc4m4kfm3/q2S5PtyK4GSQ92Jhg0raS5LwQW3KZ6S9lnQVwx772TfJN41WswHq4Qc
         n0ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UxzXC+wCVpq65U5P6/C+nSL+KawxJHJWQRhUNyFn9Qs=;
        fh=ta3oWJNUUOGDBubb9ZsHOPUNokkPfzxKTkR8JEtaNGw=;
        b=D16YUeOujUEK3hUfOlE7T/gxfIbx7fTmQi56a0WAL5RJx6pax8mDKpLA69fG8dDsvU
         U6OtzNEwaYf/ykFFvYLQG2hGVzgVOIjG/Qb54Rb6BEEDEUrs8IrS9boyirfaSBa/Iup4
         dtdFpDv8uFw4XiWwSPUn1CvU0KyqXcjyvIt+Tu3Od3bPeNGqrGMV3Cc7IfimoHhOG/XW
         fwuiu9JnrNbfEqAa6KR2WZ4/BLmCzBUvUjc+2xmHQ4keg8V9pRwWORjYOmoNuxYZ7Juf
         YQz1HL/7uqj+r8bQoe/Wc8Pnthbh2Eubqo8RYhXnAJrhwUMGOD34wQGeiMKRWzX6k52N
         Tasw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796298593; x=1796903393; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UxzXC+wCVpq65U5P6/C+nSL+KawxJHJWQRhUNyFn9Qs=;
        b=F6Dj25cqfBpJkVncDTTu/jXOLU0uYkClL/j7BIquB5mSPwIRC9JZHYgpBtwyMHyvUt
         l8oyjjqXXcFwYe7YFuQjJb1nTiEScvtCNprr54f6pc6n/AuQ6kjzOtvNyoEsgXCmlPX9
         v76Hf7Kopl0iPec5TGwhPM5yDtPlyGRRen4sYgm+7l7G92aEVEotqIqYZJhgDGeq8Jk2
         F2x2FUvzxeRKZfTD6nqLfTPefY0eOA/aNE+Y4FZzfnzcmUpoYGlMDvcaK2BvmBti/zo6
         beMNEMZtsF0GZipjUdEy7DVkypoBzyk6mG4NZb9WQNJm0VuuR7H9XEvIphpZaPBBdlg/
         QsFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298593; x=1796903393;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UxzXC+wCVpq65U5P6/C+nSL+KawxJHJWQRhUNyFn9Qs=;
        b=JBczG8jAnMG5SgEXHYIUtcfrUdrTBkpXoTGZ1sV+K82YOKYMNvTGEZzOSk8qFyKOcl
         q+8ct6KR1hJzXhOCyG0g7+ZpDMqSBMtPBCtd9GtO+hmnwk0oaNHOwrW8MnKsEzYhFBNs
         ZWUyLwB9DJ57h2LRyAWNzj7XiXSYBFr/tXyVXtc4yQ/cPdEt/QZutax07TnKUl7I1KDH
         3G4jwt3fjeA36ptyWr5AwJ1Idvqvbhrjg5e1wSUl5lcB7rnZ7MLF448nPuf2qTCXwGzU
         0jtxrjrK4Xjthc4ekzLGXxr/UeHdzzMMDdNJ9oXAnX/QPBJyBR4v+mVca21QaiOaxTaE
         WxiQ==
X-Gm-Message-State: APuU4Z/IICZHKTK8soKssEcKetz4V0DeRXrkvc7B1jEzBkyJVomXr3GA
	TQNcrTcUuVsfaG/o5PFTTRJ7hxItiMCjOvpcwhTyJWyIy8QK7l4RhWerANndERu4aex10VbKn0z
	2h5G1EbyuPnbW9uU5H1yc39Pz0RMppkU=
X-Gm-Gg: AZFdTZcre2jkK/yniezH1nHzIEc7VxpCauDHewhQ58slibTO7TeX+Kj3Up23HVQ+you
	nzVD8ooHVGNFVoJOyoA168R8inFHrKzCPEK/ah7efAo9eRqI6oPr4DCOO+oE8ou0RCid/ugJmEc
	x9C1QkDVkm8Q8ShUv8X80igfG2yZlXN8suoIoQu9oV1uX7zglol2ed3qAqpjhQTOOj8q65qQalq
	4cVsMeLf5DRt9mas8TYfnKsPEQB4UQ/bUa8MOksn6DLT7dLaAt4tJkZEn5ln9wvoOT9QRhrwdbZ
	mWwetjKCqb6MI4gPDoPw+/RBxAI2U0OnwJFZ0j2amP6N+qB5HMuPUENx41ijN9Y4EPV0DJgbqFF
	hLl2IGjFu1rEje4DdH4Rom3ps79UjtlonxcEKiHU2Qyim5mkz2M0bJBT2MReRhdqsg6R6NtVBB5
	gfYvHjeFk/nzc8VmRTZQ==
X-Received: by 2002:a05:6a00:228d:b0:89f:e1e7:e7e8 with SMTP id
 d2e1a72fcca58-8c87baca5d0mr44951795b3a.18.1796298593293; Thu, 03 Dec 2026
 03:49:53 -0800 (PST)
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
 <a49b4f6e-e8bc-4a39-bb0d-62f826b60991@kernel.org>
In-Reply-To: <a49b4f6e-e8bc-4a39-bb0d-62f826b60991@kernel.org>
From: Sangmin Lee <45sangmin99@gmail.com>
Date: Thu, 3 Dec 2026 20:49:42 +0900
X-Gm-Features: Aa3M54p3L49XUsW0wRRqhXVIHU-xlycPfK0QrMkDyDtUs-Tku1TmRZcb-v79-KE
Message-ID: <CAJC8OxJtXzX059JawknszpTaCorbvD8sGkxS42F5cYr-aaUX=w@mail.gmail.com>
Subject: Re: [PATCH mptcp-net] mptcp: return EINVAL for send queue ioctls on
 listening sockets
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

> How did you send the patch?

I sent it through Gmail. The local patch passed checkpatch.pl --strict
and git apply --stat.

> I recommend using b4 to send patches:

I'll use b4 next time. Thanks for taking the time to explain the issue
and point me to the guide. I really appreciate it.

Thanks,
Sangmin
