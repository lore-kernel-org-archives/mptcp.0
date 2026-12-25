Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798202628;
	b=u3mRYkAyH+THl3ctD+gs/FJyv+lunju8tY9Y6f5kLemu2Zn25sybSzq8gbKuxGbXF5PK
	 0t5eC1hBFg9IsrOGLi9J0UysKrHJOHeBpIZYHwrtaFgN+/1Se8I3j4Ka+a64BG1//eKpK
	 SuWy0d6PmHZ6ROlrPN3qmRTdvDwRREpbLol4ZwEAJTSlAHooWasGkFKDeDmH5Ht4QFfzW
	 hIrwhW0ItIXAfTF4MscFxJJk6dQKGuc9Xkl+Ly0lPmOSxvXAZgH91+p8h+cckAC1C7XQJ
	 45GQ415oYeAgc7zkco0nQXXTYRqj6FrC+NU4LKf1FOPjmOXXPKnVRmoz1Bwex+7glbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798202628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=euLouYBWPzlCYB39qnFZEyhmQEZkQovHFajKrbTeBQE=;
	b=xjHmzm8h88VAQIqpIS3ko5CNG0tqLzMbiIC/y2xAHe79ERQdBx1VtDRmM3XZTRg3uY1Z
	 afL/FRYXH09JEwQmtrVgM2gs/tYyb+9yXPHhauYATWN37VDadPSqYhplkf0If5s+o4soj
	 9HZEIu54ViH7onLy5ELGK4HrVkhgc0vtVYCZ0qumYbcvzcsvWHIz64wEw1IQfhAoBG3JW
	 e1acABsAoaMnVT0U8nFftsffZ0BmYngFDBdR+LVulB7OmqkgN/AwzZBITCHcWLTMSR2kw
	 us6sHW985nHCayJ+z5/Ww1FVnwN0GxQP3yGIjNngDwuEKjyBzuyp2COfJqJgfwRv6Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqWwDXuM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FE6606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqWwDXuM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09A2D1F000D9;
	Fri, 25 Dec 2026 12:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798202628;
	bh=euLouYBWPzlCYB39qnFZEyhmQEZkQovHFajKrbTeBQE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eqWwDXuMHpBWXgaVCAwaq68L+vXoElNDOsBN70JFPjgYqRfxKsCw4obZFyYuKPpmO
	 xWq0bVOzTVC2/WnV084xQV0pOxlnfrsjWu3WojEgmecCDTOgWfD4bmDUcZCvTTDVOa
	 xA2JnC7tvPD5CZKyE1q0vevtocg43/BlKf+DqjxV3HQ4hBQLExdrZdtWgKXqiGfd2Q
	 gNkyDopUPdgyzkg5DJMiCUu67NPlg6g9z9TPkbpOsYD0C+wLSE2Zkt/2CEGvLCmxzJ
	 oo5FoA+N042x0x8C3nqHo92ghaKgW37Z4ngkDU7cfE05nKGT8SubZ+PB4nMAe89j+s
	 fGNeJLE8vvn/Q==
Message-ID: <sashiko-outbox-288250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v3 04/19] tcp: fix torn CC ops when cloning a
 listener
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-4-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
 <20261225-mptcp-cmason-fixes-extract1-v3-4-1a7bf2a84b41@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 12:43:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tcp: commit message backport note references wrong preceding
  commit
--

commit 027b4e6bb3e979e20dab057380323fc5b894c3c3
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

tcp: fix torn CC ops when cloning a listener

This commit re-reads icsk_ca_ops from the listening socket with READ_ONCE()
in inet_csk_clone_lock() to prevent a torn pointer when the listener's
congestion control changes concurrently during the clone.

> Note for the backports: same conflict as with the previous commit.

[Severity: Low]
Does "the previous commit" here point to the wrong patch in the series?

The immediately preceding patch is commit "tcp: ulp: deny espintcp on a
former listener", whose backport note says it depends on unhashed_state
and does not apply to v5.15 and older.

This patch shares the inet_csk_clone_lock() indentation conflict before
55250b83b02a ("inet: reduce inet_csk_clone_lock() indent level") with
commit "tcp: ulp: fix torn ops when cloning a listener".

Naming that commit explicitly or repeating its note would avoid
misleading stable backporters into skipping v5.15 and older.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-mptcp-cmas=
on-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org?part=3D4
