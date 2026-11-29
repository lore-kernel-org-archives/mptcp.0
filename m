Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795940946;
	b=zo93g6VMN6rHpgFEee9i5xwYWmDJ5eECW5ms9w0BYqqhXgnqU6K2z5XfDf+6kZfVPJ7t
	 MzWRcVWX2A0B2klqMKlsYUUvZzkkT0hYrTdmc7iMYLU7xon89b4YQBmRX1tJEH4/pJmr/
	 KxQA0INJ2fpccHFDCjCP//SsS0fVD3bKXQMr9OmjRqpWgTXE1ymqqbv9BbeuKhjCIryB7
	 /cscV2hcS7ZZbK/ylL//ZKl+CRfYLQyyi2++Nq/SeC5afvGPG/V12AzBHoSkggfnM4Bnl
	 DtQjV+A6EhxqPyNdqMhnnSsDEk3NRnxoUhjkwG7/pUBkLczfy9F6CdS7HZiXTJnycyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n8oiI9xwxtforzqYm0zJR6gZ3SWrbZC9/qIImGX482w=;
	b=op+eirqn2FtzUt1iXoy0WtXZiEv7sn5/MRIkePOhJvAb5E9oJMMcC2fNEzaQ4ogQa72c
	 xGbpDnF3t1rXZ6d0hUfUpX3RQbX5INfN3jfbgd7peREc74Aj0Nn6WM1CNWx10SWN2Mv63
	 Qa8LNibEDZ4ReVbjCQxk8TTe/siibft4Jq8yzh+1mf41QswlBC8iGpCFUoBCRdKaWfLio
	 1NGxG6cJRcjOSv+qW0kbRxmzeMhaopQZZrVqVWdvYgiqHn/wCVlp9h3QheNJMUwY0Dd48
	 9N+Pf2qWQ05PXdDHaOqQKy7mjz1Kk0WlrgvV7SY8cghfoUa3HiLonZ1o2bB3Y6seZ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q0xLj1L6;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8BC606A31C
	for <mptcp@lists.linux.dev>; Sun, 29 Nov 2026 08:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE8BC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q0xLj1L6
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386d1859e1cso3665653eec.0
        for <mptcp@lists.linux.dev>; Sun, 29 Nov 2026 00:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795940945; x=1796545745; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8oiI9xwxtforzqYm0zJR6gZ3SWrbZC9/qIImGX482w=;
        b=q0xLj1L6NBLv4QUupRAszGGJ9K0DHfiTBtso6MBUn78kwxTRLiyI5AinqhtTd9MX9P
         sB9CfQQgmCKCN5YmXM+dyXOTW04nP8K22A1FFKRr1LLmpMKf4cETV9VqJwbWs8jd5Nac
         t06dcC6BWQzlikVoUhXsG0ynDiNLGeSNw2KGYiwXM+l21nkuSPTiiH3VM8hzzg2uBbYy
         J0DWpP6nPH2LHPlxbhdwIFvY5SCRoA3EQn2pMLzp5WRPjKnhkPuqAC29Gja+werG5vZ9
         zvP/5M6kXZO8uNIp/ZXeHKikuhc1vlzgF6IO6XFcMhQ+Pv2mGacv63QmiFzlPkyyhvel
         NSPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795940945; x=1796545745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8oiI9xwxtforzqYm0zJR6gZ3SWrbZC9/qIImGX482w=;
        b=z/LUlEP4MEIcqOfdm/8seu+qWcfGQ1zgtspvO7YCwJ6L4UB4oEOuo8sL38yzCy20tJ
         SV3RIXskSzEc+fbQvWsWQLiuk+mWy+aKKYlrVm4NWvpfbWB4aDOgBw2e91BT9mJZXgtu
         9dddyL7bDdZLazvpE1BE4/uwpWheJPH7CzQkPuWuf0sLpBfvwZktYm0SGAgm4EtNaaRH
         EKkBmc1IW0jEegcaEElbeW1Vao7AwGNAZeLr/lJn2omLRsPy+YtUiHuc5PtJN5xkiowY
         +ZEKN6LmfRq803bD6q6dMsuZAlq4UnJ4nuoHAl7PWky8POjFVnULvB83yOZKsF+rUMc6
         h35w==
X-Forwarded-Encrypted: i=1; AL+hErHqR1+w/4IwNtSAgkwoV7m7puYnWoEZb1Ts138iiOS0BsKGu7ESUAjJRAi/lTtRG6rqv8QO/g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8+jdLRcm0s17YZs7fVb6cDGjSQFE7yNXzjC/BBnUi1HyatgDv/
	TrOa53BxBq6r5CszkBH7UhJIvuQDUmiNf1dbq61BjxAvEb7sErxp7L5D
X-Gm-Gg: AZFdTZcmgkm35tQwtgmkOfImuZ+/1pQkIMSHCfjqF9yiuhUdvz95eM5uRVyP33b23eo
	tjyzr5PQjgp6iaCFU0fQif66JmudE7tS3D8VeIZt5ERemvUOTF8cUa6Dj3PE1AQ0S0x3mXoIw1u
	+q28urQtPcHaFK/jd/FwulzYFU1pSIfVYQLtGn4NT2w9R/A8YKiIXg/T0f2/7ibLktY5OkA8vUU
	yeHfDww5I0bEbM3dwPxFrwLyVrkAn+2k1Mmyo+Uw2F13cdaWyc/XPlSdlMY4iTYs/JnMn9Bx9pg
	2KRCovxuvA0xz/7/SNHI64B0zxGiSuU+9mPQECkli7iui8ijCxdjByCS/jXH90ex6ZZ6Dge+M/d
	j4EjEvf/YV0oBC/T3qbFwlybcKGxscmzTEeU+LrjzaJbfJfhLMGCGYOGuf2XKW4nsiETfT/bLqj
	UOG7w8Vj2aeCg0vSpen0Oj8Czb0/MnS9YZrN+q+xwU0Ja62kIjuk50a2xrlmJCbMwDTlZpEiVvX
	9eK4yO3w+Pew4I10cFIUOgOo/2TotGp2z/USYp3tzWuEOP1HBEydf8Eyg/nTBIMcEqP5c+Be8wk
	w0Lt2rrjV0dPfQVyg+pPKZbswQ==
X-Received: by 2002:a05:7300:51d4:b0:384:fef7:5876 with SMTP id 5a478bee46e88-384fef75c78mr33144123eec.24.1795940944761;
        Sun, 29 Nov 2026 00:29:04 -0800 (PST)
Received: from localhost ([2605:52c0:1:e99:982a:f6ff:fe2e:6e83])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm32417441eec.2.2026.11.29.00.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 00:29:04 -0800 (PST)
From: Lin Lei <llleigoing@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev,
	netdev-bot+sashiko@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	horms@kernel.org,
	martineau@kernel.org,
	geliang@kernel.org,
	llleigoing@outlook.com
Subject: Re: [PATCH net 2/3] net: bound receive window predictions before narrowing
Date: Sun, 29 Nov 2026 08:29:00 +0000
Message-ID: <20261129082900.2001560-1-llleigoing@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a64fbd90-4cba-42b8-977c-ac98171c39e6@kernel.org>
References: <20261117052200.1507847-1-llleigoing@outlook.com> <20261117052200.1507847-3-llleigoing@outlook.com> <179516297347.3136.13553293180683672285@kernel.org> <20261129063755.1972521-1-llleigoing@gmail.com> <a64fbd90-4cba-42b8-977c-ac98171c39e6@kernel.org>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Matt,

On Sun, 29 Nov 2026 08:50:46 +0100, Matthieu Baerts wrote:
> I didn't check in details, but if this behaviour is specific to MPTCP, and
> if it can be easily fixed on MPTCP side, then better to do so. So option
> 2.
>
> (Note about your previous email: maintainers and reviewers are
> currently overloaded, and I don't think they will be able to go through
> long emails replies. It might be easier for them if you send patches or
> new versions containing short and specific questions around them.)

Thanks a lot for the feedback and the helpful advice! I will follow up
with concise patches and see what the maintainers think.

Thanks,
Lin
