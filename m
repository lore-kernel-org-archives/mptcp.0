Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416068;
	b=jZZyhrbfK8Na+h0qv9+tXVgGnNHJ1vfPqO/hkj6B1XDTmge0Qhsw76f1Mh0iLKspXnOx
	 IAhoRhZyBbOQXzoHVRiZ3jkqHlME093ivHTDaOVnPYtTsD4mgVSf5Dk8U84RDYwwrC6et
	 KjoMOTu2GzIdFygvTe+XxN/10ZPwgyfBedqL8znAp/9lfbdXc5l07NtI+eXJgvc6Y+rbD
	 L3Ip0Y6Pr14lnVAOjUDhsnTWlJ7J+DO1CJ6CjlEtyMTYev/hC3hemW3b2uiJNkxNAERrZ
	 dFKk90JR0onNmAfhkt+nNb6QTDINQ1Wux1Mx7xHbf0UjEqfr+qRBcjKmEBsIv73g6OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416068;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ttNP+l0+l9jKhbN2j8x5GnWcJU88AYaPmyoQAP4fTcY=;
	b=oJaFSSq1BznPhIJ+yDzUe/a1F4jePsCu6oI1Ez0mUFlxHJf+t9798vfip/iGkFuSC8vO
	 Wm6qEi5K3FohNnRoHiK9N/lkBTz/hJvFU18r8o0MkInQWF9rIhb69oML00LXqGoIS1Fxq
	 2U8G+8vVZFuyh403XobTC5tvxRKqFvtRWYl+5RAhG6TGuZi7hmJJMlAmZp7x6oeudxHXL
	 wluheJcoSATP4WbVnCIiCu3qXr6Y3XLSCXN1qwR/EoyuZ5KJGbUAE9J1NiDzBApHrOpz7
	 rknq/PjH5RgzYeG2u0JjrPsh3qEXzsv/diRXpvEA/tKxGm1LZbJ0G1FbJE+PcHQNR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CM7QFkhX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88020606A334
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 10:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CM7QFkhX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 347011F01565;
	Wed, 16 Dec 2026 10:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416068;
	bh=ttNP+l0+l9jKhbN2j8x5GnWcJU88AYaPmyoQAP4fTcY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CM7QFkhXWBNpv3lGhDTx/iQTJmXWjHaNOvIhoyC8oqRL5aiiRZfHjH6XDNaz1Av+C
	 ixCX18gbAOLU3L5TjMUQ1b7GNlGmUPOpmmGbiTsu2hNLH/rcN9zLEeF8p0Je1dcT+k
	 lnUbBjjEJk1Y/UmeQxnwrZGiTNquj3xQD1rD9iG8OdOIkWZG4Moq1boYT8+hLTVJ5w
	 fW03bE4+q+lC/K5AJxzaj8rlwp6VDa1HMnNwXYGyAwth1Jm5h0YNJFiX3W+DSkuMip
	 93vMNXPs0zLJMptOw90pYg/xwZX3006bo09ZT+cXoza9aIqUeXy6hQxRETvgsL3KH5
	 AdtQ8AneWtwtw==
Message-ID: <f8aff736-8d38-4889-b244-d5f9cb99589a@kernel.org>
Date: Wed, 16 Dec 2026 11:14:24 +0100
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
Subject: Re: [PATCH mptcp-net v10 1/2] mptcp: pm: in-kernel: fullmesh: skip
 closed subflows
Content-Language: fr
To: gang.yan@linux.dev
Cc: Abdul Wasey <w453y.me@gmail.com>, mptcp@lists.linux.dev,
 "Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
References: <20261127213756.4154872-1-w453y.me@gmail.com>
 <20261127213756.4154872-2-w453y.me@gmail.com>
 <46df7273bf182ac9e1666c706d3f56d3af8d0b59@linux.dev>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 xsFNBFXj+ekBEADxVr99p2guPcqHFeI/JcFxls6KibzyZD5TQTyfuYlzEp7C7A9swoK5iCvf
 YBNdx5Xl74NLSgx6y/1NiMQGuKeu+2BmtnkiGxBNanfXcnl4L4Lzz+iXBvvbtCbynnnqDDqU
 c7SPFMpMesgpcu1xFt0F6bcxE+0ojRtSCZ5HDElKlHJNYtD1uwY4UYVGWUGCF/+cY1YLmtfb
 WdNb/SFo+Mp0HItfBC12qtDIXYvbfNUGVnA5jXeWMEyYhSNktLnpDL2gBUCsdbkov5VjiOX7
 CRTkX0UgNWRjyFZwThaZADEvAOo12M5uSBk7h07yJ97gqvBtcx45IsJwfUJE4hy8qZqsA62A
 nTRflBvp647IXAiCcwWsEgE5AXKwA3aL6dcpVR17JXJ6nwHHnslVi8WesiqzUI9sbO/hXeXw
 TDSB+YhErbNOxvHqCzZEnGAAFf6ges26fRVyuU119AzO40sjdLV0l6LE7GshddyazWZf0iac
 nEhX9NKxGnuhMu5SXmo2poIQttJuYAvTVUNwQVEx/0yY5xmiuyqvXa+XT7NKJkOZSiAPlNt6
 VffjgOP62S7M9wDShUghN3F7CPOrrRsOHWO/l6I/qJdUMW+MHSFYPfYiFXoLUZyPvNVCYSgs
 3oQaFhHapq1f345XBtfG3fOYp1K2wTXd4ThFraTLl8PHxCn4ywARAQABzSRNYXR0aGlldSBC
 YWVydHMgPG1hdHR0YmVAa2VybmVsLm9yZz7CwZEEEwEIADsCGwMFCwkIBwIGFQoJCAsCBBYC
 AwECHgECF4AWIQToy4X3aHcFem4n93r2t4JPQmmgcwUCZUDpDAIZAQAKCRD2t4JPQmmgcz33
 EACjROM3nj9FGclR5AlyPUbAq/txEX7E0EFQCDtdLPrjBcLAoaYJIQUV8IDCcPjZMJy2ADp7
 /zSwYba2rE2C9vRgjXZJNt21mySvKnnkPbNQGkNRl3TZAinO1Ddq3fp2c/GmYaW1NWFSfOmw
 MvB5CJaN0UK5l0/drnaA6Hxsu62V5UnpvxWgexqDuo0wfpEeP1PEqMNzyiVPvJ8bJxgM8qoC
 cpXLp1Rq/jq7pbUycY8GeYw2j+FVZJHlhL0w0Zm9CFHThHxRAm1tsIPc+oTorx7haXP+nN0J
 iqBXVAxLK2KxrHtMygim50xk2QpUotWYfZpRRv8dMygEPIB3f1Vi5JMwP4M47NZNdpqVkHrm
 jvcNuLfDgf/vqUvuXs2eA2/BkIHcOuAAbsvreX1WX1rTHmx5ud3OhsWQQRVL2rt+0p1DpROI
 3Ob8F78W5rKr4HYvjX2Inpy3WahAm7FzUY184OyfPO/2zadKCqg8n01mWA9PXxs84bFEV2mP
 VzC5j6K8U3RNA6cb9bpE5bzXut6T2gxj6j+7TsgMQFhbyH/tZgpDjWvAiPZHb3sV29t8XaOF
 BwzqiI2AEkiWMySiHwCCMsIH9WUH7r7vpwROko89Tk+InpEbiphPjd7qAkyJ+tNIEWd1+MlX
 ZPtOaFLVHhLQ3PLFLkrU3+Yi3tXqpvLE3gO3LM7BTQRV4/npARAA5+u/Sx1n9anIqcgHpA7l
 5SUCP1e/qF7n5DK8LiM10gYglgY0XHOBi0S7vHppH8hrtpizx+7t5DBdPJgVtR6SilyK0/mp
 9nWHDhc9rwU3KmHYgFFsnX58eEmZxz2qsIY8juFor5r7kpcM5dRR9aB+HjlOOJJgyDxcJTwM
 1ey4L/79P72wuXRhMibN14SX6TZzf+/XIOrM6TsULVJEIv1+NdczQbs6pBTpEK/G2apME7vf
 mjTsZU26Ezn+LDMX16lHTmIJi7Hlh7eifCGGM+g/AlDV6aWKFS+sBbwy+YoS0Zc3Yz8zrdbi
 Kzn3kbKd+99//mysSVsHaekQYyVvO0KD2KPKBs1S/ImrBb6XecqxGy/y/3HWHdngGEY2v2IP
 Qox7mAPznyKyXEfG+0rrVseZSEssKmY01IsgwwbmN9ZcqUKYNhjv67WMX7tNwiVbSrGLZoqf
 Xlgw4aAdnIMQyTW8nE6hH/Iwqay4S2str4HZtWwyWLitk7N+e+vxuK5qto4AxtB7VdimvKUs
 x6kQO5F3YWcC3vCXCgPwyV8133+fIR2L81R1L1q3swaEuh95vWj6iskxeNWSTyFAVKYYVskG
 V+OTtB71P1XCnb6AJCW9cKpC25+zxQqD2Zy0dK3u2RuKErajKBa/YWzuSaKAOkneFxG3LJIv
 Hl7iqPF+JDCjB5sAEQEAAcLBXwQYAQIACQUCVeP56QIbDAAKCRD2t4JPQmmgc5VnD/9YgbCr
 HR1FbMbm7td54UrYvZV/i7m3dIQNXK2e+Cbv5PXf19ce3XluaE+wA8D+vnIW5mbAAiojt3Mb
 6p0WJS3QzbObzHNgAp3zy/L4lXwc6WW5vnpWAzqXFHP8D9PTpqvBALbXqL06smP47JqbyQxj
 Xf7D2rrPeIqbYmVY9da1KzMOVf3gReazYa89zZSdVkMojfWsbq05zwYU+SCWS3NiyF6QghbW
 voxbFwX1i/0xRwJiX9NNbRj1huVKQuS4W7rbWA87TrVQPXUAdkyd7FRYICNW+0gddysIwPoa
 KrLfx3Ba6Rpx0JznbrVOtXlihjl4KV8mtOPjYDY9u+8x412xXnlGl6AC4HLu2F3ECkamY4G6
 UxejX+E6vW6Xe4n7H+rEX5UFgPRdYkS1TA/X3nMen9bouxNsvIJv7C6adZmMHqu/2azX7S7I
 vrxxySzOw9GxjoVTuzWMKWpDGP8n71IFeOot8JuPZtJ8omz+DZel+WCNZMVdVNLPOd5frqOv
 mpz0VhFAlNTjU1Vy0CnuxX3AM51J8dpdNyG0S8rADh6C8AKCDOfUstpq28/6oTaQv7QZdge0
 JY6dglzGKnCi/zsmp2+1w559frz4+IC7j/igvJGX4KDDKUs0mlld8J2u2sBXv7CGxdzQoHaz
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <46df7273bf182ac9e1666c706d3f56d3af8d0b59@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Gang,

On 28/11/2026 01:02, gang.yan@linux.dev wrote:
> Reviewed-by: Gang Yan <yangang@kylinos.cn>

Thank you for the review. FYI, I'm not supposed to accept a tag for
another address than the one of the sender. Of course, here I know they
are the same, so I added them, but it might not work on other ML.

(I don't know if adding an entry in .mailmap would help, ideally you
should send such email with your @kylinos email address I suppose. Maybe
check with Hangbin to see what he does.)

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

