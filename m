Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218327;
	b=aLHcWYLO5zQ4M/R7T4vOgD/aTO9iNjO2vODs2umFTJdR7YaLEVm2P35Xr+0JUnuV4dMQ
	 9iots6Cka2zp6ATvAL9kDeToc3ZIHXH22Bp0IdFZsMXOy99gSxfj7efij94SDGQoGg5bf
	 acJCmK4idq/trgsorHrrxyxguSzipsPO1w+n+uZT8fvnpGCR+JXvOeh85xmu0kEcHQAFL
	 JKs10q5Vvi3mFguF1zUKTvgFmc80qRp92A9aFM+sgS+JaynV/BjkcD6c4x+DQFNkACTEN
	 HoNduZTa6gDssVC8qgeQ/3S9/IIWQ5cNYAdmvteklfzmgnznB93EnaKHXrtV5zjJdzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=PLqN7FgeXGPKxIEOJaZHObiwq69AaNEEvnTpSusaz68=;
	b=aJ9GUaNfJHGVIsu+mE1lgUlzbw/FGidjB7nER73C7SOScpvpfSsLBmtZyvJtp132bBEu
	 5+HAtpq6xy5vq1ZLgRlT3Rjj3OMytorCX6JRX5H9gX2dhDIFYYGUYX1/gpwVMYsRMiQtz
	 e1ZGLqi4KvbH08JRbTQeOjsvr47Qp/7v8w9qIU01qnj9NGCdVFmSdCMLnr8DFUyqTmiju
	 7KAXGx1wpdRT6v0bIEeWGQ91Q9eir3X1G1HbxanpxvANFEodVUsQNdRHIu9539wmFchII
	 bboHP9WIZmywWNQvrJxEsznbh6VlaNF4ehZnW/fNpQrP0zGJ9n3lG7CKpVvEYBskbsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dmm6DDVA;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B531606A323
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 17:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B531606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dmm6DDVA
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-560753073acso43471161cf.2
        for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 09:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798218326; x=1798823126; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PLqN7FgeXGPKxIEOJaZHObiwq69AaNEEvnTpSusaz68=;
        b=Dmm6DDVAM0/KbssVeAzwY6teeKQKHjkgUdEYojlGWgeqdqHRpQjjv8q5awTD8w45vJ
         oYJdX60hjyDVUFKMQJzR+mEyn0fafUaLsWsQkv6k/HNaxd+61+tWtJuW5s7YuFmA/6pm
         r4IgKAjYAkdDjT5yL4I8CyR/XT2rfNMDItcRMkpFhraJLVzXtdIea69JBVYXljHBXdhB
         SnDDi3bB80JZAeB+NBaM3/sXmXSGkAMOSwEhsqrAhMQLombvzhrIffHpMkExJ3DcQq/P
         itYmzr6DKjejgYrUhOFMvGGX566ktgnIJ4EbyPDYeU7uZE1ObaLNXiU0lRYfKLHczleZ
         yQ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218326; x=1798823126;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PLqN7FgeXGPKxIEOJaZHObiwq69AaNEEvnTpSusaz68=;
        b=fBw4eLuV2reiWOWZC6tFFnPsEBN6hLMSjEcDRIsbuTdrjhRd8e+7tchldhHJt6FNET
         ZmsSybISgfAoEiC/wi2a8dxbtvpMjpf+wo2tyTW6mJsJG0h5aj90X7vogjpik8fIF7om
         ZtH2ucWKWnHdGdawUsOmU0gdz8Fxg/ihuXT7mRn/AGXSc0k14wXBFxKzOsnxSB+t8tn8
         SpmiCHqf8cJu7i26589Y/YxM5K0N+PQ6IuMjoN5tK1W4AnvTHFtA58Of2DOG7Pl9Imhu
         J0GMMdfbXUjy0xeMKGxtb9onKrZmpTJvhwk5AHKj0hP9ggM1fHA9Up4xgoeNn2llY6vX
         5Cuw==
X-Forwarded-Encrypted: i=1; AL+hErGTjsn1UV8YEnhqGya7/KE3rBRHzgglQslBoF4ITYlYMkhziLew5+mY9D6WZx8N978srpb2rA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGDOdGyu36SnSP8XQQJLb/yw0Ef6IFdwkF3NMx6yXYya/UHWIIt
	7vT0DlU1Gzwb52cCTVjEN7910tWDT1i/jSap86QVOEgcUuLDDtmbbza9XFjSYRDeo/oizJ/EeNw
	R8xelN4TsGQ==
X-Received: from qtri2.prod.google.com ([2002:ac8:7642:0:b0:560:7697:c7ee])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5f4d:0:b0:533:3bd5:b6e0
 with SMTP id d75a77b69052e-5608f49dcb3mr204128881cf.59.1798218325941; Fri, 25
 Dec 2026 09:05:25 -0800 (PST)
Date: Fri, 25 Dec 2026 12:05:25 -0500
In-Reply-To: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
Message-ID: <willemb.16757a26cb7c@google.com>
Subject: Re: [PATCH RFC net-next 00/10] Add support for software timestamping
 using auxiliary clocks
From: Willem de Bruijn <willemb@google.com>
To: Christopher S M Hall <christopher.s.hall@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, John Stultz <jstultz@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jason Xing <kerneljasonxing@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Christopher S M Hall <christopher.s.hall@intel.com>
Content-Type: text/plain; charset="utf-8"

Christopher S M Hall wrote:
> Please provide feedback on the proposed socket interface and
> timestamp implementation. The patchset adds support for
> software timestamping using auxiliary clocks. The primary users
> are time synchronization daemons like PTP4L or Chrony.
> 
> POSIX auxiliary clocks (CLOCK_AUX0..CLOCK_AUX7) allow user space to
> maintain independent time bases. AUX clocks are unrelated to
> CLOCK_REALTIME and use an independent timekeeper.  Auxiliary
> time-bases are typically used with PTP and propagated using a
> non-default (!=0) PTP/gPTP domain.  The PHC interface currently
> supports AUX clocks with hardware timestamping, but software
> timestamping with AUX clocks is not supported.  The standard API for
> software timestamps generated via SO_TIMESTAMPING, SO_TIMESTAMP[NS],
> SIOCGSTAMP[NS], and PF_PACKET rings support CLOCK_REALTIME only.
> 
> This series adds SOF_TIMESTAMPING_BIND_CLOCKID and struct
> so_timestamping_clockid to bind a socket's software timestamps to
> CLOCK_REALTIME or one of CLOCK_AUX0..CLOCK_AUX7:

Very initial high level question, can you give more context on the
justification: what problem is this series aiming to solve?
