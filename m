Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362826;
	b=y9i7jV/AdTUdd0pKQ5i6m4Upd3zABilhprYbpzzoXw+/LwjC1rCD6p0kvflDBz5dTZMX
	 ggXDDLkEyFD7LU6s1rEzjOhjLmYpIpWOSk0/iN9JlFhWfSIvLGWVWATc0m0wTx00Za3XP
	 FwRECw/d8kvA3Hac3JGCOkwjxZC8ieu4F15FICohEc2JNXH62xcQz5PBiqH9RybryQ6ld
	 qNkMNxqE59Gyi7x+W6aOcZVmANrBlTxOY85/XA7nsITz4PIcH26M0iHNW0utBCyN/vGaZ
	 1gHATGSKjeRjuACzBp2cIDI84V1EiM3EzJSFKqNDL7DEsvC0578S8xj9dkl4MhOUpGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=kC/L8UPVqbOw87zquS5sVu+OJvLmYNTmoB2U7j9pXbI=;
	b=Izx4eQqIkwlrqrAQsKscayd3j8GsazMahj20/ASoX41K6mDCxr4x9lQbs3ylrIh3Q+GC
	 7KeUg51Z0y8jGHg62E74Qz06OvZQNaYMDVdo9hzpIwBwYRWwdZE5hnwL2+O72ZyHyxGM4
	 wnhv5/6WzUc9x5aRKBp1Ix05kZjkuH6eSuL/Po0RKusQuOS2b1MMrDHzWeJLLXbOvHXlz
	 IdiZXr3OHjMdBWiF0a/4VsQ6VDcSeFuCT0OinPuqP53tIXlu9Xj+igDFZhcQQPt28YJCf
	 Tl3YKjjjBorU6SQYcNgmRFfA0u7xp09CN90P3qfzCm+nSZAxH7fQsamGqcvrSzlbnPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3je2KrO;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF300606A31D
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 19:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF300606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3je2KrO
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f1d18fbb98so8916425ad.3
        for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 11:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797362825; x=1797967625; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kC/L8UPVqbOw87zquS5sVu+OJvLmYNTmoB2U7j9pXbI=;
        b=w3je2KrOkzBzY3LYwVDCiGDbRgPABIMuq79lvIpSibC54KIZ5iZbbCMZrFvf9p4tLi
         UOow2YbwL9VpWfYcWowTcfjj7GRqKpAuW9ocSvBTHNEJ+43xqFYrcowxnkGCr6wDULr3
         OszoNdIztnpMcpBd1ibcIRqNlm4GjSzlM561k8Fc5ymt2le7jb01eLi2CyvML7Bv1DQT
         Y0K27Ob8ajoAu3ywkWVEJKZiz6FYWcNUQsQC6J+Ummnr/Nax77HujkbBrvd+LQYIpjl1
         DsWQxihwXujXWzEVFQK4Ypu5h6ipQhhKM9d/SIujLSwYbUhtziYqMesmjYZzXJhq5d70
         dpnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362825; x=1797967625;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kC/L8UPVqbOw87zquS5sVu+OJvLmYNTmoB2U7j9pXbI=;
        b=RH8tX1t3MYr+YlA3R2XPqUFZsrvnPuOhmuJu4K8UT6BSD1m3Wnlow8ltS8CJpY+PZK
         Shob8Wih6zVvqDJUvOn1gAht/nSi9KCBZw/8wsYDgceFjnOYZzv+GV10ZDNbhMvSyuQn
         V7tMAeUWdVIPxYWk+/QecdiOu7yAonbkHaUiVPR1QQNaH9GUOF/dNC1rxfYqPYqCRKVz
         HACBA5l9OWHNf7d+GMi3lBhgqdLg0SVhr2xqKgNpTpA1sdunsc1ECquUTwZ65CaNtdlE
         SVBwwVi3DrpPmcb5GwF9n5wY2xosMYy8xk8YAPP+6Lr3c4KSl3nlBKY/Uej4iKw19uA1
         4NAQ==
X-Gm-Message-State: AB4q+uHq+pgEgRVsMuOxP12UPOp4VDqZByc1r/PxvzzNsTURinjXIiDB
	YSB/njNTtT3atuXxICUjtNRXTZSXRxV2mSoSc2JirEHgVP3+XS71J9H6va6J
X-Gm-Gg: AZFdTZdsjF7gsgZKjuMyeS0NqfkKDhpc+I9UP7bz4i8Ta2AaJy6g05I0i5cLrK8lr8H
	/7kyKUhQnEIHejsMu8OYhYdsmsGjdk0NrMB5GjDceIsycmlChpR6YzcO7z8UdGU3aeOVD03pj0A
	niN6I57mP9L+oXE33Tc+m+sBsn3m1oWdyHsceE+qla1MECoIvvbJrdb606JTw3FxbswWPLSAZBQ
	XGih76arjG0EhxxrWO5BL+RsL7hKQsFSLnn7l1ba/t+UpV9iPwnhvgTQ/iBBqxn3JXVsGmA7WNU
	tbNDgE6P2CNldjzJnTZCglW9oBC0ES6OE5F2owoQtEX1TR4wdGhTC0baWuvW8WLFY2VpB1GlWPb
	fo22j4EZMotyA/xCWZwZL6yU906pc0xNKTELXdB8TK6JWtBnnF+jxEoxQd4vuDxnn3v4skPBMpL
	hCWETZdruSdva3uh5VGfbOu7zJbj6tjJJwUk+FVqzVruq7aIMBe2eefl4I35Of59IPl+xzdxepC
	Z5Elld2FbSdgzRX6E2gq+z5PWs5fLCZoo092oScr75y9b4G0g/fWeiZVD3l0tUa8QvjifStrZNL
	hQAXA85hBQh7dJ7+MqdBuxFgdtvGk48RXUeLBzTtJA==
X-Received: by 2002:a17:902:ef43:b0:2ed:99b9:7fd8 with SMTP id d9443c01a7336-2f51f2cf55fmr2665305ad.30.1797362824952;
        Tue, 15 Dec 2026 11:27:04 -0800 (PST)
Received: from github.com ([4.155.149.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm26291595ad.54.2026.12.15.11.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:27:04 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261215-mptcp-mib-inval-opt-v4-0-4ed301edbdd9@kernel.org>
References: <20261215-mptcp-mib-inval-opt-v4-0-4ed301edbdd9@kernel.org>
Subject: Re: [PATCH mptcp-next v4 0/3] mptcp: options: MIB for invalid &
 drop suboptions
Message-ID: <d5064e44-c230-1342-c4fc-236e8bc9148f@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 19:27:03 +0000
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
- KVM Validation: debug (except selftest_mptcp_join): Unstable: 1 failed =
test(s): selftest_diag =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only =
selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only=
 bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only =
bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-loss(6)=
 regression:sched-rmem(6) regression:sched-serverlim validation:sched-loss =
=E2=9A=A0=EF=B8=8F  (3 improvements, 91 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/496147=
59926

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/795b36f1b641
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1244540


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
