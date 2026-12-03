Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318984;
	b=tzIVrmX5jDIj1fzNDrDQth7QrS76Qq3KScWwwn8+BH/iq1b2855pfPImQJt/mIL0ulSl
	 vKsuj8FQZWCRJ0UKm2TeC7d73plc84fUiRovljEYyd2qwL/cGIzka7a0AR0xUWP/I7/7Z
	 ya+a7hAq4XUz902Z+ZhxawnfxlvrkVRp5V2M8trD6XKxucPKmx7JuqBm9goYFDhIcNjzw
	 fKa66whPZ9FIfvZFgnPco5h98jIzBShPMrqE9SzyIod+cqbfHxzLjJHHmS4/oXDLIMvFj
	 1z8BMQLcAx1tMkdHLSMjxtw+fzXAtf/PY4HeS1JrrP2vKT81qIbvAK2vUWk4nGSk7ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318984;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=e9imkcOtb3Ku3uc51e6kilLVy8LaQd7XnavFamja+2E=;
	b=zV2PqRZ60S4TlGqJPY76g5A9xGQa/UcDLleVSOa+7R/YmTBC7T6MIDCZnCoNC38UCRyK
	 ATkgPobi2A5qI3WGchLnDq+1/D9EMLvnFoNb97bi0hp/nTUUcIGaBjnjvrE3PvlVmrZlr
	 pHFtt2UVn7/uEkn5T7itfjmtHv+eLl5xIqrrwtIjQAiLJYzUFA6uwwk0qqkKnjrOPnpXS
	 ty9eM9rOV33NQDuNdnDpCdgD8fnRSHb31QPEkKcUAdoInwqYe/WaUqsjV8sExU1yNH822
	 B1BLMxWQfFbDp+KNGe4L2m1bE19IKzCSOOtxnQuInwmGWb3TiwPsjR8Hunsve6POPkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jsDou/Uj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C423F606A32D
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 17:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsDou/Uj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 440A61F00898
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 17:29:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318984;
	bh=e9imkcOtb3Ku3uc51e6kilLVy8LaQd7XnavFamja+2E=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=jsDou/UjYIRsgJdkOiTennDfSVUC4l5xghmqtEBZfOoGUN8attj45fIgpky4sLjcO
	 2WnB2YSYBprV9QM/IoGc/kPWyy3tcpAg4z1L4wQnTxIfDI95jWROEaaovt352ct+wo
	 x4D0BZ+KUkwOdVYpN5WKzW2+N86YLoU42hEkSUE30ZULpjziqXCNFAmDF3ik8eYBrS
	 kNcPBFy1E6xUVRcCx0Ut2XOMOlPwnneYx6UKiEnNzYcd8h3Srmnwbx3NnKm9w27sWE
	 i2EKAZcguDzNxxtud6fr8lmSpTVZFIVrV1s98tXg97qrWUBvigT67ZIYoGUcsVGu+r
	 /rg7i/X0Bps7A==
Message-ID: <f8dfca3d-00b4-40db-92e7-0e7d14abd74d@kernel.org>
Date: Thu, 3 Dec 2026 18:29:42 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH mptcp-next 0/2] selftests: mptcp: exercise socket options
 across listen and accept
Content-Language: fr
To: mptcp@lists.linux.dev
References: <179630953224.20.3586549954582163150.mptcp-525-0000@gmail.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179630953224.20.3586549954582163150.mptcp-525-0000@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ruilin,

On 03/12/2026 15:52, Ruilin Mao wrote:> The late_bind test currently
creates a TCP socket for its MPTCP and
> SCTP variants. The first patch uses the fixture protocol. The second
> checks which options reach an accepted socket, including the difference
> between an orderly close and an abortive close with SO_LINGER. It also
> exercises receive timestamps on negotiated MPTCP connections.

Thank you for working on that.

> https://github.com/multipath-tcp/mptcp_net-next/issues/525

The ticket suggests to use Packetdrill:

  https://github.com/multipath-tcp/packetdrill/

Why did you not use it? I think it would be better to do that there,
with small and readable .pkt scripts instead of new long .c files.

You can use this docker image to help to set up everything:

  https://github.com/multipath-tcp/mptcp-upstream-virtme-docker#packetdrill

Also, check what is not cover today: things have changed since 2024 when
the ticket has been created.

  https://ci-results.mptcp.dev/lcov/export/mptcp/sockopt.c.gcov.html

One last important thing: please work on one series at a time (except if
one is stall), and wait at least 24h for Clashiko to review your patches
before sending any new version:

  https://netdev-ai.bots.linux.dev/sashiko/

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

