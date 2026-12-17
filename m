Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534905;
	b=DMNq1ylHzBU2j5Zrp85tWNQr5umkHJaLutW6usZeKoywmklXmp2aDqHpfvGFQTPauwQK
	 pi/kdlKXZvZU0ngoXvsqkJxtAb8rZEefa5AfCC0SLZxYHt2CSIxzYn4Ct7KWHj7qxKXWB
	 XkvBOe1XgQBJQMVjH7ntKRSSVoAA2nc4CIJxUlgroI1btSEDSQW33NgFT78tVcTXhJV2l
	 1Rf3q0YthTIAMiG3e+QHnsMd0q7UYZ160yJ68qeVAEhFcrYdwvhYa1qrPz2+bXwXVyeht
	 vCQTJtwCBS+2strPe5GQRc+MnEI2HuKWHX085kTGW3FAM9I77lOBDJwk34uRQ/fziRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534905;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hF/va7w5UG5HsbX1SbFsswf58KXSVrepXI7zl43vRrI=;
	b=LD2syNZ6XIWcTp9UVyzuGhnvQLMpctv5YWPO+np56oHGxwWXRne3MPu1TEJlabfAEo2K
	 YFEw22ysuLgVfLs7FWsicRQvz7gHR8Emsz4dfJyLe4vmJmImvyHqJiTK7RmP4Lv2922Q1
	 VxVfrj40LkqluJddsfgHY5FEHdd5SYHpMHNK/ZTVp02z2cavieC0Q+pzuxiWUITF+55p3
	 Wudi4mV5smYLfrcJjVAlXu6c1+jz94Q635Z0xSfr64Zxgud0P0vVhpRHpjhQ5rtZaQ5u4
	 zTbSgjJ8m3P3InMG5FAlX1KQbPY/noZd7rDKYDcwF25x1SVFmhlI2FoWPipdHHL8lsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmipJ4LM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6334F606A6A0;
	Thu, 17 Dec 2026 19:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmipJ4LM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F02AD1F000D9;
	Thu, 17 Dec 2026 19:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534905;
	bh=hF/va7w5UG5HsbX1SbFsswf58KXSVrepXI7zl43vRrI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YmipJ4LMnuH/Jxy6DTrQpXE/+D160uotQm60obC1GyJQP1kiKWXZ4wh5SN9etirOC
	 CsL0U67hPGnZVW/5MXG0lfch+gHs1o/fT5732bSvrIkoR+ZMAy93hffqVll3eYoZUE
	 HROhyv8e51lAXxtGzuKQ4+gWYG1eI4YW6GLbIyS/IAaIhmB0rXroeEE/0/piSdvILB
	 yCQ82MD0XAGyzWZxxwWqlRqBJ//slMo7jHewW/qfhcOgAhGZJ4krkhUbhFu+s236M/
	 6VnscSskLXSIwhbAUtTAdh/6Q+L3hsXK0bht1h/au5UI8yGuf1eXf0SrVDXx8wDwoq
	 ni/euRIA+EQNw==
Message-ID: <cffd03c3-db53-4b49-ad79-1f47217c8036@kernel.org>
Date: Thu, 17 Dec 2026 20:15:00 +0100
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
Subject: Re: [PATCH net-next 00/13] mptcp: misc non-urgent fixes for v7.5
Content-Language: fr
To: netdev@vger.kernel.org
Cc: Geliang Tang <geliang@kernel.org>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Florian Westphal <fw@strlen.de>, mptcp@lists.linux.dev,
 Josef Bacik <josef@toxicpanda.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, Lin Lei <llleigoing@gmail.com>,
 Zqiang <qiang.zhang@linux.dev>, Mat Martineau <martineau@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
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
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 14/12/2026 19:47, Matthieu Baerts (NGI0) wrote:
> Here are some unrelated fixes, for issues mostly found by code
> inspection or during reviews. They are not urgent, and can be backported
> if it is easy to do so:
> 
> - Patch 1: clear the error of the previous connection on connect(), as
>   TCP does, not to report it for the new one. A fix for v5.17.
> 
> - Patch 2: clear DEFER_CONNECT on disconnect, as TCP does, not to try to
>   connect again at the next write(). A fix for v6.1.
> 
> - Patch 3: no longer send a reset when disconnecting in SYN_SENT: TCP
>   does not send one either. A fix for a fix introduced in v6.18 and
>   backported to v6.1.
> 
> - Patch 4: when sendto(MSG_FASTOPEN) fails, do not close a listener, nor
>   drop the data still to be read on a closed connection. A fix for a fix
>   introduced in v6.2 and backported to v6.1.
> 
> - Patch 5: do not copy the fastopening flag from a listener to a new
>   socket: its disconnect could be refused. A fix for a fix introduced in
>   v6.2 and backported to v6.1.
> 
> - Patch 6: when listen() is called again on a listener, do not count it
>   twice, nor send a second creation event. A fix for v6.2.
> 
> - Patch 7: do not charge the memory of a subflow twice to the memory
>   cgroup when it joins during accept(). A fix for v6.19.
> 
> - Patches 8-9: do not count the endpoint of the initial subflow as used
>   each time it is re-added with the signal and subflow flags: new
>   endpoints were no longer used after a while. A fix, with a test, for a
>   fix introduced in v6.11 and backported to v6.1.
> 
> - Patch 10: add missing memory barriers when a DATA_FIN is received, not
>   to delay its processing on weakly-ordered architectures. A fix for
>   v5.9.
> 
> - Patch 11: do not count the data read with MSG_PEEK in the receive
>   buffer autotuning: reading the same data several times was growing
>   this buffer, up to its limit. Found when investigating another issue
>   with this autotuning. A fix for a fix introduced in v6.12 and
>   backported to v6.1.
> 
> - Patch 12: do not count the DATA_FIN in SIOCINQ: TCP does not count the
>   FIN either. A fix for v5.17.
> 
> - Patch 13: with TCP_CM_INQ, only count the end of the stream after a
>   DATA_FIN or a FIN, as TCP does, e.g. no longer after a reset.

TL;DR regarding the AI reviews: pointing at pre-existing issues (some of
them were already fixed, the rest is fixed on my side) so no new version
expected from my side.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

